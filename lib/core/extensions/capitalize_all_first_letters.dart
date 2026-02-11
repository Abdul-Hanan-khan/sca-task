extension StringCasingExtension on String {
  /// Capitalizes the first letter of each word
  String capitalizeAllFirstLetter() {
    if (isEmpty) return this;

    return split(' ')
        .map((word) =>
    word.isEmpty ? word : word[0].toUpperCase() + word.substring(1))
        .join(' ');
  }

  /// Capitalizes only the first letter of the string
  String capitalizeFirstLetterOnly() {
    if (isEmpty) return this;
    return this[0].toUpperCase() + substring(1);
  }
}
