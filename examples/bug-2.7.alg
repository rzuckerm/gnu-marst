comment
http://www.bildungsgueter.de/Algol60/Pages/Marst-Fehler-S001.htm

Verteiler, der einen Namensparameter verwendet (Fehler)

Fuer in Verteilern aufgefuehrte Marken werden zu strenge
Sichtbarkeitsregeln implementiert, die zulaessige Spruenge in compound
statements verhindern.

Bei Verteilern wurde ein Problem bemerkt, wenn der Index des Verteilers
ein durch Namensaufruf uebergebener formaler Parameter ist.

Bei der Ausfuehrung der Anweisung

   goto sw[idx]

tritt ein Speicherzugriffsfehler auf;

begin
  comment
   *  When compiled with the MARST Algol-to-C Translator, Version 2.7,
   *  this program terminates with a memory access error when the
   *  switch index is computed in procedure execSwitch.
   ;

  procedure execSwitch(idx);
    integer idx;
  begin
    switch sw := label1, label2;

    goto sw[idx];     comment  ERROR OCCURS HERE  ;
    label1:  outstring(1, "Case 1\n");
             goto exit proc;
    label2:  outstring(1, "Case 2\n");
    exit proc:
  end  execSwitch;

  execSwitch(1);
  execSwitch(2)
end
