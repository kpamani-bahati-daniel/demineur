import 'dart:io';
import 'dart:math';

import 'package:ansicolor/ansicolor.dart';

void afficherGrille(int largeurGrille, int hauteurGrille, List<int> grille) {
  stdout.writeln("c/l   a   b   c   d   e   f   g   h");
  stdout.writeln("    ---------------------------------");
  var numCol = 1;
  for (var i = 0; i < grille.length; i++) {
    if (i % largeurGrille == 0) {
      stdout.write("$numCol   ");
      numCol += 1;
    }
    stdout.write("| X ");
    if (i % largeurGrille == largeurGrille - 1) {
      stdout.write("|\n    ---------------------------------\n");
    }
  }
}
import 'package:demineur/demineur.dart';

void main(List<String> arguments) {
  var execution = true;
  String? choixUtilisateur;
  int largeurGrille = 8;
  int hauteurGrille = 8;
  int tailleGrille = largeurGrille * hauteurGrille;
  int nombreMines = 5;

  // TODO initialiser la grille

  final penVert = AnsiPen()..green();

  var grille = List<int>.generate(tailleGrille, (i) => 0);
  var grille = genererGrille(largeurGrille, hauteurGrille, nombreMines);
  var cellulesActives = List<bool>.generate(tailleGrille, (i) => false);

  while (execution) {
    stdout.write('\x1B[2J\x1B[0;0H');
@@ -38,12 +28,30 @@ void main(List<String> arguments) {
    if (choixUtilisateur != null) {
      print("dernier coup: ${penVert(choixUtilisateur)}");
    }
    afficherGrille(largeurGrille, hauteurGrille, grille);
    afficherGrille(largeurGrille, hauteurGrille, grille, cellulesActives);
    // TODO informer l'utilisateur qu'il peut jouer
    stdout.write(penVert("Saisissez votre coup (cl) ou q pour quitter: "));
    choixUtilisateur = stdin.readLineSync();
    choixUtilisateur = choixUtilisateur?.toLowerCase();
    if (choixUtilisateur == null) {
      print("erreur");
      continue;
    }
    execution = choixUtilisateur != "q";
    // TODO valider si le choix de l'utilisateur est un coup valide.

    if (choixUtilisateur.length < 2) {
      stdout.writeln("[Erreur]: choix invalide");
      continue;
    }

    var col = choixUtilisateur.codeUnitAt(0) - 97;
    var ligne = int.parse(choixUtilisateur[1]) - 1;
    var index = ligne * largeurGrille + col;

    if (index > tailleGrille) {
      stdout.writeln("[Erreur]: choix invalide");
      continue;
    }
    cellulesActives[index] = true;
  }
}