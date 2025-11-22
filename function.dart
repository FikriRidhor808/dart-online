void main() {
  final greeting = greet(address: 10,name: "fikri");
  print(greeting);
}

greet({String ? name, required int address}) {
  return "my name is $name from $address aveanue";
}
