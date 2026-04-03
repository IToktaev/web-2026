PROGRAM NameString(INPUT, OUTPUT);
USES
  DOS;
VAR
  Name, QueryString: STRING;
  PosName: INTEGER;
BEGIN {NameString}
  QueryString := GetEnv('QUERY_STRING');
  PosName := Pos('name=', QueryString);

  WRITELN('Content-Type: text/html');
  WRITELN;

  IF PosName > 0
  THEN
    BEGIN
      Name := Copy(QueryString, PosName + 5, Length(QueryString) - 5);
      WRITELN('Hello dear, ', Name ,'!')
    END
  ELSE
    WRITELN('Hello Anonymous!')
END. {NameString}
