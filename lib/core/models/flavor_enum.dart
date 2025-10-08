enum Flavor {
  prod("prod"),
  dev("dev"),
  staging("staging");

  final String name;
  const Flavor(this.name);

  static Flavor fromString(String value) {
    return Flavor.values.firstWhere(
      (flavor) => flavor.name == value,
      orElse: () => Flavor.prod,
    );
  }

  @override
  String toString() => name;
}
