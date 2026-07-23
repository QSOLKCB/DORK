;"DORK v2.0.0 - a meme-laden fork of the classic Zork source."
"DORK for
        The Great Under-Moderated Internet
    Based on the open-source Zork I source.
    DORK modifications (c) 2026 QSOL-IMC. Released under the MIT license."

<VERSION ZIP>

<CONSTANT RELEASEID 200>

<SETG ZORK-NUMBER 1>

<SET REDEFINE T>

<OR <GASSIGNED? ZILCH>
    <SETG WBREAKS <STRING !\" !,WBREAKS>>>

<PRINC "Compiling DORK v2.0.0 with technology older than your tech lead
">

<FREQUENT-WORDS?>

<INSERT-FILE "GMACROS" T>
<INSERT-FILE "GSYNTAX" T>
<INSERT-FILE "1DUNGEON" T>
<INSERT-FILE "GGLOBALS" T>

<PROPDEF SIZE 5>
<PROPDEF CAPACITY 0>
<PROPDEF VALUE 0>
<PROPDEF TVALUE 0>

<INSERT-FILE "GCLOCK" T>
<INSERT-FILE "GMAIN" T>
<INSERT-FILE "GPARSER" T>
<INSERT-FILE "GVERBS" T>
<INSERT-FILE "1ACTIONS" T>
