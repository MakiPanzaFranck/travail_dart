void main() {
  int nombre = 58;
  print("Arabe -> Romain : $nombre = ${arabeRomain(nombre)}");

  String romain = "LVIII";
  print("Romain -> Arabe : $romain = ${romainArabe(romain)}");
}

String arabeRomain(int nombre) {
  List<int> valeurs = [1000, 900, 500, 400, 100, 90, 50, 40, 10, 9, 5, 4, 1];
  List<String> symboles = [
    "M", "CM", "D", "CD", "C", "XC",
    "L", "XL", "X", "IX", "V", "IV", "I"
  ];

  String resultat = "";
  int i = 0;

  while (nombre > 0) {
    if (nombre >= valeurs[i]) {
      resultat += symboles[i];
      nombre -= valeurs[i];
    } else {
      i++;
    }
  }

  return resultat;
}

int romainArabe(String romain) {
  int total = 0;
  int i = 0;

  while (i < romain.length) {
    int valeur1 = valeurRomaine(romain[i]);

    if (i + 1 < romain.length) {
      int valeur2 = valeurRomaine(romain[i + 1]);

      if (valeur1 < valeur2) {
        total += valeur2 - valeur1;
        i += 2;
      } else {
        total += valeur1;
        i++;
      }
    } else {
      total += valeur1;
      i++;
    }
  }

  return total;
}

int valeurRomaine(String symbole) {
  switch (symbole) {
    case "I":
      return 1;
    case "V":
      return 5;
    case "X":
      return 10;
    case "L":
      return 50;
    case "C":
      return 100;
    case "D":
      return 500;
    case "M":
      return 1000;
    default:
      return 0;
  }
}