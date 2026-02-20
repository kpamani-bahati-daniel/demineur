import 'dart:io';
import 'dart:math';

import 'package:ansicolor/ansicolor.dart';

void afficherGrilleTest(
  int largeurGrille,
  int hauteurGrille,
@@ -26,6 +28,9 @@ void afficherGrille(
  int hauteurGrille,
  List<int> grille,
  List<bool> cellulesActives,
  AnsiPen celluleVidePen,
  AnsiPen celluleMarqueurPen,
  AnsiPen celluleMinePen,
) {
  stdout.writeln("c/l   a   b   c   d   e   f   g   h");
  stdout.writeln("    ---------------------------------");
@@ -35,9 +40,58 @@ void afficherGrille(
      stdout.write("$numCol   ");
      numCol += 1;
    }
    stdout.write(cellulesActives[i] ? "| ${grille[i]} " : "| X ");

    if (i % largeurGrille == 0) {
      if (cellulesActives[i]) {
        if (grille[i] == 0) {
          stdout.write(celluleVidePen("|"));
        } else if (grille[i] > 0) {
          stdout.write(celluleMarqueurPen("|"));
        } else {
          stdout.write(celluleMinePen("|"));
        }
      } else {
        stdout.write("|");
      }
    }

    if (cellulesActives[i]) {
      if (grille[i] == 0) {
        stdout.write(celluleVidePen(" ✓ "));
      } else if (grille[i] > 0) {
        stdout.write(celluleMarqueurPen(" ${grille[i]} "));
      } else {
        stdout.write(celluleMinePen(" 💀 "));
      }
    } else {
      stdout.write(" X ");
    }

    if (i % largeurGrille == largeurGrille - 1) {
      stdout.write("|\n    ---------------------------------\n");
      if (cellulesActives[i]) {
        if (grille[i] == 0) {
          stdout.write(celluleVidePen("|"));
        } else if (grille[i] > 0) {
          stdout.write(celluleMarqueurPen("|"));
        } else {
          stdout.write(celluleMinePen("|"));
        }
      } else {
        stdout.write("|");
      }
      stdout.write("\n    ---------------------------------\n");
    } else {
      if (cellulesActives[i]) {
        if (grille[i] == 0) {
          stdout.write(celluleVidePen("|"));
        } else if (grille[i] > 0) {
          stdout.write(celluleMarqueurPen("|"));
        } else {
          stdout.write(celluleMinePen("|"));
        }
      } else {
        stdout.write("|");
      }
    }
  }
}
@@ -88,3 +142,38 @@ List<int> genererGrille(int largeurGrille, int hauteurGrille, int nombreMines) {
  }
  return grille;
}

void activerCellules(
  int index,
  int largeurGrille,
  int hauteurGrille,
  List<int> grille,
  List<bool> cellulesActives,
) {
  print("index:$index ");
  if (cellulesActives[index]) return;
  cellulesActives[index] = true;

  if (grille[index] != 0) return;
  var y = index % largeurGrille;
  var x = index ~/ largeurGrille;

  for (var dx = -1; dx <= 1; dx++) {
    for (var dy = -1; dy <= 1; dy++) {
      if (dx == 0 && dy == 0) continue;
      var nx = x + dx;
      var ny = y + dy;

      if (ny >= 0 && ny < largeurGrille && nx >= 0 && nx < hauteurGrille) {
        var nouvelIndex = nx * largeurGrille + ny;
        activerCellules(
          nouvelIndex,
          largeurGrille,
          hauteurGrille,
          grille,
          cellulesActives,
        );
      }
    }
  }
}