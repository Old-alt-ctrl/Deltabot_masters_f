
TYPE
	VisionCam_typ : 	STRUCT 
		Trigger : BOOL; (*OUT - Spusteni expozice*)
		ImgAcqReady : BOOL; (*IN - Kamera pripravena*)
		ImgProcActive : BOOL; (*IN - Kamera vypocitava*)
		AccAcquisitions : USINT; (*IN - Citac prijatych triggeru*)
		ComAcquisitions : USINT; (*IN - Citac dokoncenych obrazku*)
		FailAcq : USINT; (*IN - citac failed acquisitions*)
	END_STRUCT;
	VisionBlob_typ : 	STRUCT 
		Enable : BOOL; (*OUT - povoleni funkce*)
		NumResults : USINT; (*IN - pocet nalezenych predmetu*)
		PosX : DINT; (*IN - souradnice X [px] nebo [mm] dle kalibrace*)
		PosY : DINT; (*IN - souradnice Y [px] nebo [mm] dle kalibrace*)
		Orientation : INT; (*IN - natoceni [°]*)
		Area : UDINT; (*IN - plocha [px ^2] nebo [mm ^2] dle kalibrace*)
		NumSearMax : USINT := 1; (*OUT - pocet maximalne moznych predmetu k nalezeni*)
	END_STRUCT;
	Vision_typ : 	STRUCT 
		Cam : VisionCam_typ;
		Blob : VisionBlob_typ;
	END_STRUCT;
END_TYPE
