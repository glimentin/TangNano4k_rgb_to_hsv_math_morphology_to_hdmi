Параметры

Кадр камеры	HActive = 640, VActive = 480 (в комментариях оставлены 160×120)

Кадр HDMI	1280×720 @ 60 Гц (h_total 1650, v_total 750)

Клоки	I_clk 27 МГц → serial_clk 371,25 МГц → pix_clk 74,25 МГц; XCLK камеры 12 МГц

Порог шара	H ≤ 20 или H ≥ 235, S ≥ 90, V ≥ 20

Морфология	closing 3×3 (дилатация → эрозия)


Описание модулей

src/video_top.v	video_top	Верхний уровень. Сброс, PLL, делитель XCLK, подключение камеры, кадровый буфер, HyperRAM, генератор синхросигналов, HSV-тракт, порог, морфология, run-finder и HDMI-передатчик. Здесь заданы HActive/VActive, порог красного и логика кнопки: key_flag ? RGB565 : HSV & маска. Содержит вспомогательные Reset_Sync (синхронный сброс) и key_flag (антидребезг, переключение режима по нажатию).

src/rgb_to_hsv.v	rgb_to_hsv, pipeline, hsv_div	RGB565 → HSV (H и S — 8 бит, V — 6 бит). Два делителя hsv_div (конвейер на 17 ступеней), полная латентность 19 тактов; pipeline задерживает DE, HS/VS и сами RGB-данные на ту же величину, чтобы картинка и маска совпадали по времени.

src/math_filter_morfology.v	low_complexity, ram_3bit	Морфологический фильтр 3×3 (эрозия/дилатация) с построчной памятью на WIDTH значений. Два экземпляра подряд (er_dil=1 → er_dil=0) дают операцию closing — убирает одиночные шумовые пиксели, не уменьшая размер пятна.

src/run_fifo.v	run_finder, run_fifo_manager, run_fifo	run_finder находит горизонтальные серии единичных пикселей (start/end по строке) и отдаёт текущие координаты x_start_o/y_start_o; run_fifo_manager упаковывает серии в 17-битные слова и добавляет служебные маркеры «конец строки» / «конец кадра»; run_fifo — FIFO в режиме FWFT глубиной 8. В этой сборке потребитель серий (blob_detector) ещё не подключён.

src/threshold_and_detect.v	red_filter	Параметризуемый порог «красный / не красный» в HSV (границы H, минимумы S и V). Оставлен как отдельный готовый модуль; в текущей сборке не инстанцируется — та же логика записана инлайн в video_top.v.

src/camera/sccb_Controller.v	sccb_Controller	Автомат инициализации сенсора: выдержка сброса (≈8 мс при 12 МГц), затем запуск записи регистров, сигнал done по завершении.

src/camera/sccb_Interface.v	sccb_Interface	Программный мастер SCCB (I²C-подобный) на линиях SIOC/SIOD: побайтовая запись «адрес регистра + значение».

src/camera/sccb_Registers.v	sccb_Registers	ROM на 177 записей: таблица регистров OV2640 (сброс, BANK_SEL, формат, окно, экспозиция, AWB).

src/camera/cmos_8_16bit.v	cmos_8_16bit	Склеивает два 8-битных слова сенсора в одно 16-битное (RGB565), формируя корректный de.

src/video_frame_buffer/video_frame_buffer.v	Video_Frame_Buffer_Top	Кадровый буфер: пишет поток с камеры в HyperRAM в домене PIXCLK, читает в домене pix_clk по запросу syn_gen. Развязывает частоты камеры и HDMI.

src/hyperram_memory_interface/hyperram_memory_interface.v	HyperRAM_Memory_Interface_Top	IP-контроллер внешней HyperRAM: команды/адрес/данные, init_calib после калибровки.

src/syn_code/syn_gen.v	syn_gen	Генератор HS/VS/DE и сигнала чтения O_rden для кадра 1280×720 при 74,25 МГц; окно чтения задаётся I_rd_hres/I_rd_vres (640×480).

src/dvi_tx/dvi_tx.v	DVI_TX_Top	IP-передатчик DVI/HDMI: кодирование TMDS, 3 пары данных + пара клока. Вход — RGB888, de, hs, vs.

src/gowin_pllvr/GW_PLLVR.v	GW_PLLVR	PLL для HyperRAM: формирует memory_clk из 27 МГц.

src/gowin_pllvr/TMDS_PLLVR.v	TMDS_PLLVR	PLL для HDMI: serial_clk (×5 от пиксельного) и clkoutd 12 МГц на XCLK камеры. Делитель CLKDIV (DIV_MODE="5") даёт pix_clk.

src/dk_video.cst	—	Привязка выводов: TMDS (28/27, 30/29, 32/31, 35/34, LVDS25), камера (PIXCLK 41, PIXDATA 40…22, HREF 42, VSYNC 43), SCCB (SCL 44, SDA 46), XCLK 33, key 15, I_clk 45, I_rst_n 14.

src/dk_video.sdc	—	Тайминги: I_clk 27 МГц, serial_clk 371,25 МГц, pix_clk 74,25 МГц.
