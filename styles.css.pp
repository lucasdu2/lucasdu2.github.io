#lang pollen

◊(define inner 1)
◊(define edge (* inner 2))
◊(define fontsize 16)
◊(define bgcolor "#F2F0EF")
◊(define highlightcolor "#fca199")
◊(define linkcolor "#A2574F")
◊(define hovercolor "#ED2100")
◊(define bordercolor "#222021")
◊(define accentcolor "#E2522F")
◊(define altcolor "#AA22FF")
◊(define altcolorlight "#f5e6ff")
◊(define bodywidth 42)
◊(define h1-ratio 2.0)
◊(define h2-ratio 1.5)
◊(define h3-ratio 1.2)
◊(define footer-ratio 0.65)
◊(define nav-ratio 0.8)
◊(define multiplier 1.4)

 ::-moz-selection {
  background: #99c3fc;
}

::selection {
  background: #99c3fc;
}

@font-face {
  font-family: "Roboto";
  src: url('fonts/RobotoTTF/Roboto-Regular.ttf');
  font-weight: normal;
  font-style: normal;
}

@font-face {
  font-family: "Roboto";
  src: url('fonts/RobotoTTF/Roboto-Bold.ttf');
  font-weight: bold;
  font-style: normal;
}

@font-face {
  font-family: "Roboto";
  src: url('fonts/RobotoTTF/Roboto-Medium.ttf');
  font-weight: 600;
  font-style: normal;
}

@font-face {
  font-family: "Roboto";
  src: url('fonts/RobotoTTF/Roboto-Italic.ttf');
  font-weight: normal;
  font-style: italic;
}

@font-face {
  font-family: "Roboto";
  src: url('fonts/RobotoTTF/Roboto-Thin.ttf');
  font-weight: 300;
  font-style: normal;
}


@font-face {
  font-family: "Iosevka";
  src: url('fonts/Iosevka-Regular.woff2');
  font-weight: normal;
  font-style: normal;
}

html {
  font-size: ◊|fontsize|px;
  font-family: "Roboto", sans-serif;
  display: table;
  margin: auto;
  background: ◊|bgcolor|;
  height: 100%;
}

mark {
  background-color: ◊|highlightcolor|;
}

underline {
  text-decoration: underline;
}

.highlight {
  border-top: 1px solid;
  border-bottom: 1px solid;
}

.highlight pre {
  font-size: 1em;
  font-family: "Iosevka", monospace;
  padding-left: 1em;
}

a {
  color: ◊|linkcolor|;
}

a:hover {
  color: ◊|hovercolor|;
}

.post-table {
  margin-top: 1em;
  margin-bottom: 1em;
  border-collapse: collapse;
  width: 100%;
  font-family: "Roboto", sans-serif;
}

.post-item {
  font-size: 1em;
  font-weight: normal;
}

.post-item a {
  text-decoration: none;
}

.post-item td {
  padding: 0.1em;
}

.post-item td:nth-of-type(2) {
  font-family: "Iosevka", monospace;
  font-size: 1em;
  font-weight: normal;
}

.id-table {
  width: 100%;
  border-collapse: collapse;
  margin-bottom: 1em;
}
.id-table td {
  vertical-align:top;
}

.id-table table tr:nth-of-type(2) td {
  border-left: 1px dotted #000080;
  padding-left: 1em;
  font-size: 0.8em;
  color: #66615E;
}

code {
  font-family: "Iosevka", monospace;
  font-size: 1em;
}

aside {
  padding: 1em;
  font-size: 0.9em;
  border-left: 8px solid #949392;
  background: #C9C8C7;
}

.callout {
  padding: 1em;
  text-align: center;
  font-weight: 600;
  border-top: 8px solid #fb7367;
  background: ◊|highlightcolor|;
}

details.reveal {
  margin: 3px 0;
}

details.reveal > summary {
  cursor: pointer;
  font-weight: 600;
}

details.reveal > .reveal-body {
  margin-top: 0.5em;
  padding-left: 1em;
  padding-top: 0.3em;
  padding-bottom: 0.3em;
  padding-right: 0.3em;
  border-left: 3px solid ◊|altcolor|;
  background: ◊|altcolorlight|;
  font-size: 0.9em;
}

header {
  background-color: #C9C8C7;
  display: flex;
  flex-flow: row wrap;
  justify-content: space-between;
  gap: 10%;
  border: 1px solid #949392;
  border-top: 20px solid #000080;
}

header nav {
  font-size: 1em;
  padding-top: 0.2em;
}

header nav a {
  color: ◊|bordercolor|;
  text-decoration: none;
  font-family: "Iosevka", monospace;
  font-size: ◊|nav-ratio|em;
  padding: 0.1em 0.5em;
  background-color: #949392;
  border: 1px solid #66615E;
  box-shadow: 4px 4px;
  margin-right: 1em;
}

header nav a:hover {
  color: #000080;
}

.portrait {
  width: 8.8em;
  float: left;
  margin-right: 1.5em;
  border: 1px solid ◊|bordercolor|;
}

body {
  width: ◊|bodywidth|em;
  display: table-cell;
  vertical-align: top;
  margin: ◊|edge|em;
  padding-left: ◊|inner|em;
  padding-right: ◊|inner|em;
  font-size: 1em;
  line-height: ◊|multiplier|;
}

span .name {
  font-size: ◊|h1-ratio|em;
  font-family: "Roboto", sans-serif;
  font-weight: bold;
  margin: 0em;
  padding-left: 0.2em;
}

h1 {
  font-size: ◊|h1-ratio|em;
  font-family: "Roboto", sans-serif;
  font-weight: bold;
  margin: 0em;
  padding-left: 0.2em;
}

h2 {
  font-size: ◊|h2-ratio|em;
  padding: 0.1em;
  margin-bottom: 0em;
  font-family: "Roboto", sans-serif;
  font-weight: 600;
  border-bottom: 1px solid #949392;
  background: #e6e5e5;
  text-align: center;
}

h3 {
  font-size: ◊|h3-ratio|em;
  padding: 0.2em;
  font-family: "Roboto", sans-serif;
  font-weight: 600;
  text-align: center;
  border-bottom: 1px dotted ◊|bordercolor|;
  background: #e6e5e5;
}

hr {
  border: none;
  border-bottom: 2px solid ◊|accentcolor|;
}

footer {
  padding-top: 1em;
  text-align: center;
  border-top: 1px dotted ◊|bordercolor|;
  font-family: "Iosevka", monospace;
  font-size: ◊|footer-ratio|em;
  line-height: 1.2;
  margin-bottom: 2em;
}

/* --- narrow layout adjustments --- */
@media screen and (max-width: 450px) {
  .portrait {
      float: none;
      display: block;
      margin-left: auto;
      margin-right: auto;
      margin-bottom: 0.8em;
  }
}
