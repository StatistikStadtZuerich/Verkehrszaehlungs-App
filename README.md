# Verkehrszählungen Shiny App(s)

Golem-basierte Shiny Applikation(en) um die Verkehrszählungen auf der Website darzustellen.

## Datenaufbereitung

Die Datenaufbereitung erfolgt unter Verwendung des [sszvz-Verkehrszählungs-Packages](https://github.com/StatistikStadtZuerich/sszvz-Verkehrszaehlungen), das dezidierte Funktionen zur Verfügung stellt, um die App nicht noch komplizierter zu machen.

## Config für MIV/Velo

Die Applikation verwendet das File unter `inst/golem-config.yml` (Aufbau wie ein "normales" config). Indem lokal die Umgebungsvariable geändert wird, z.B. mit `Sys.setenv("GOLEM_CONFIG_ACTIVE" = "miv")` oder `Sys.setenv("GOLEM_CONFIG_ACTIVE" = "velo")` kann zwischen den zwei Varianten der App gewechselt werden. Beim Entwickeln sollten immer beide Varianten (miv, velo) getestet werden!

Fürs Deployment auf shinyapps.io funktioniert der Wechsel basierend auf der Umgebungsvariable nicht (man kann shinyapps.io keine Umgebunsvariablen mitgeben), daher wird in der Pipeline das File überschrieben mit einem der beiden YAML-Files im dev-Ordner. Wenn man die Konfiguration anpasst, muss das daher jeweils immer an beiden Orten parallel angepasst werden!

Fürs Deployment auf der CMP kann eine Umgebungsvariable gesetzt werden.
