FUNCTION_BLOCK RunningLight
VAR_INPUT
    bStart: BOOL;           (* Start/Stop vom EL1809 Eingang *)
    tInterval: TIME := T100ms; (* Zeit zwischen LED-Wechsel *)
END_VAR

VAR
    nPosition: INT := 0;    (* Aktuelle LED-Position (0-15) *)
    tTimer: TON;            (* Timer für Intervall *)
    nOutputValue: UINT := 0; (* Ausgabewert für EL2809 *)
    bLastStart: BOOL := FALSE; (* Speichert vorherigen Start-Status *)
END_VAR

(* Timer starten wenn bStart aktiv *)
tTimer(IN:= bStart, PT := tInterval);

(* LED-Position auf nächsten Kanal setzen wenn Timer abgelaufen *)
IF tTimer.Q THEN
    nPosition := (nPosition + 1) MOD 16;
    tTimer(IN:= FALSE); (* Timer zurücksetzen *)
END_IF

(* Ausgabewert berechnen: Nur ein Bit aktiv *)
IF bStart THEN
    nOutputValue := SHL(1, nPosition);
ELSE
    nOutputValue := 0;
    nPosition := 0; (* Position zurücksetzen wenn gestoppt *)
END_IF

bLastStart := bStart;
