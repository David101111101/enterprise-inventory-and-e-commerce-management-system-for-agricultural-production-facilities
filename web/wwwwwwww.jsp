<%-- 
    Document   : wwwwwwww
    Created on : 07-dic-2013, 18:21:57
    Author     : david_000
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
 

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Strict//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-strict.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
  <head>
    <meta http-equiv="content-type" content="text/html; charset=utf-8"/>
    <title>
      Google Visualization API Sample
    </title>
    <script type="text/javascript" src="//www.google.com/jsapi"></script>
    <script type="text/javascript">
      google.load('visualization', '1', {packages: ['corechart']});
    </script>
    <script type="text/javascript">
      function drawVisualization() {
        // Create and populate the data table.
        var data = google.visualization.arrayToDataTable([
          ['x', 'Cats', 'Blanket 1'],
          ['A',   6,       8],
          ['B',   2,       2],
          ['C',   4,       1],
          ['D',   8,       0.5],
          ['E',   7,       1],
          ['F',   7,       0.5],
          ['G',   8,       1],
          ['H',   4,       0.5],
          ['I',   2,       1],
          ['J',   0,     0],
          ['K',   0,       0],
          ['L',   0,     50],
          ['M',   0,       0],
          ['N',   40,       0]
        ]);
      
        // Create and draw the visualization.
        new google.visualization.LineChart(document.getElementById('visualization')).
            draw(data, {curveType: "function",
                        width: 500, height: 400,
                        vAxis: {maxValue: 10}}
                );
      }
      

      google.setOnLoadCallback(drawVisualization);
    </script>
  </head>
  <body style="font-family: Arial;border: 0 none;">
    <div id="visualization" style="width: 500px; height: 400px;"></div>
  </body>
</html>
​