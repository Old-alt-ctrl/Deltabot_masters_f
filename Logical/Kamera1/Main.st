
PROGRAM _INIT
	(* Insert code here *)
END_PROGRAM

PROGRAM _CYCLIC
	(* Insert code here *)
	IF butBlobEn THEN
		gVision.Blob.Enable := TRUE;
	ELSE
		gVision.Blob.Enable := FALSE;
	END_IF
		
	ObjCaptured := FALSE;
	
	IF gVision.Cam.ImgAcqReady AND NOT gVision.Cam.ImgProcActive AND NOT gVision.Cam.Trigger THEN
		gVision.Cam.Trigger := TRUE;
	END_IF
	IF gVision.Cam.AccAcquisitions <> LastAccAcq THEN
		gVision.Cam.Trigger := FALSE;
		LastAccAcq := gVision.Cam.AccAcquisitions;
	END_IF
	IF gVision.Cam.ComAcquisitions <> LastCompAcq THEN
		LastCompAcq := gVision.Cam.ComAcquisitions;

		IF gVision.Blob.NumResults > 0 THEN
			CurPosY := DINT_TO_REAL(gVision.Blob.PosY) * 0.01;

			IF HasPrevPos AND (PrevPosY < VirLineY) AND (CurPosY >= VirLineY) THEN
				CapPosX := DINT_TO_REAL(gVision.Blob.PosX) * 0.01;
				CapPosY := CurPosY;                                  // Poloha podél pásu
				CapAng := INT_TO_REAL(gVision.Blob.Orientation) * 0.01;
				ObjCaptured := TRUE;
			END_IF;

			PrevPosY := CurPosY;
			HasPrevPos := TRUE;
		ELSE
			HasPrevPos := FALSE;
		END_IF;
	END_IF;
END_PROGRAM

PROGRAM _EXIT
	(* Insert code here *)
	 
END_PROGRAM

