
PROGRAM _INIT
	(* Insert code here *)
	
	
END_PROGRAM

PROGRAM _CYCLIC
	(* Insert code here *)
	ObjCaptured := FALSE;
	IF butBlobEn THEN
		gVision.Blob.Enable := TRUE;
		TrigTimer(IN := NOT gVision.Cam.Trigger, PT := T#50ms);

		IF TrigTimer.Q AND gVision.Cam.ImgAcqReady AND NOT gVision.Cam.ImgProcActive AND NOT gVision.Cam.Trigger THEN
			gVision.Cam.Trigger := TRUE;
		END_IF;
		IF gVision.Cam.AccAcquisitions <> LastAccAcq THEN
			gVision.Cam.Trigger := FALSE;
			LastAccAcq := gVision.Cam.AccAcquisitions;
		END_IF;
		IF gVision.Cam.ComAcquisitions <> LastCompAcq THEN
			LastCompAcq := gVision.Cam.ComAcquisitions;

			IF gVision.Blob.NumResults > 0 THEN
				CurPosX := DINT_TO_REAL(gVision.Blob.PosX) * 0.01;

				IF HasPrevPos AND (PrevPosX < VirLineX) AND (CurPosX >= VirLineX) THEN
					CapPosY := DINT_TO_REAL(gVision.Blob.PosY) * 0.01;
					CapPosX := CurPosX;
					//CapAng := INT_TO_REAL(gVision.Blob.Orientation) * 0.01;
					ObjCaptured := TRUE;
				END_IF;

				PrevPosX := CurPosX;
				HasPrevPos := TRUE;
			ELSE
				HasPrevPos := FALSE;
			END_IF;
		END_IF;
	ELSE
		gVision.Blob.Enable := FALSE;
		gVision.Cam.Trigger := FALSE;
		TrigTimer(IN := FALSE);
		HasPrevPos := FALSE;
		LastAccAcq := gVision.Cam.AccAcquisitions;
		LastCompAcq := gVision.Cam.ComAcquisitions;
	END_IF;
		
END_PROGRAM

PROGRAM _EXIT
	(* Insert code here *)
	 
END_PROGRAM

