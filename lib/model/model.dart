class Employee {
  int id;
  String firstName;
  String lastName;
  String email;
  String phone;
  String image;
  String company;
  String department;
  Employee({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
    required this.image,
    required this.company,
    required this.department,
  });
  factory Employee.fromJson(Map<String, dynamic> json) {
    return Employee(
      id: json["id"],
      firstName: json["firstName"],
      lastName: json["lastName"],
      email: json["email"],
      phone: json["phone"],
      image: json["image"],
      company: json["company"]["name"],
      department: json["company"]["department"],
    );
  }
}