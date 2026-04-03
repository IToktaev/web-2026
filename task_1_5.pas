PROGRAM SarahRevere(INPUT, OUTPUT);
USES
  DOS;
VAR
  Lanterns, QueryString: STRING;
  PosLanterns: INTEGER;
BEGIN {SarahRevere}
  QueryString := GetEnv('QUERY_STRING');
  PosLanterns := Pos('lanterns=', QueryString);

  IF PosLanterns > 0
  THEN
    Lanterns := Copy(QueryString, PosLanterns + 9, 1);

  WRITELN('Content-Type: text/html');
  WRITELN;

  IF Lanterns = '1'
  THEN
    WRITELN('The British are coming by land.')
  ELSE
    IF Lanterns = '2'
    THEN
      WRITELN('The British are coming by sea.')
    ELSE
      WRITELN('Sarah didn''t say')
END. {Sarah revere}
