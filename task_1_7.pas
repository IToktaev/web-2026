PROGRAM WorkWithQueryString(INPUT, OUTPUT);
USES
  DOS;
VAR
  QueryString: STRING;
FUNCTION GetQueryStringParameter(Key: STRING): STRING;
VAR
  StartPos, EndPos, StartValue: INTEGER;
  SubStr: STRING;
BEGIN {GetQueryStringParameter}
  StartPos := Pos(Key + '=', QueryString);

  IF StartPos > 0
  THEN
    BEGIN
      StartValue := StartPos + Length(Key) + 1;

      SubStr := Copy(QueryString, StartValue, Length(QueryString));

      EndPos := Pos('&', SubStr);

      IF EndPos > 0
      THEN
        GetQueryStringParameter := Copy(SubStr, 1, EndPos - 1)
      ELSE
        GetQueryStringParameter := Copy(SubStr, 1, Length(SubStr))
    END
  ELSE
    GetQueryStringParameter := 'parameter ' +  Key + ' does not exist!'
END; {GetQueryStringParameter}

BEGIN {WorkWithQueryString}
  QueryString := GetEnv('QUERY_STRING');

  WRITELN('Content-Type: text/plain');
  WRITELN;
  WRITELN('First Name: ', GetQueryStringParameter('first_name'));
  WRITELN('Last Name: ', GetQueryStringParameter('last_name'));
  WRITELN('Age: ', GetQueryStringParameter('age'))
END. {WorkWithQueryString}
