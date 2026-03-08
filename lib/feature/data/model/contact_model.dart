class ContactModel {
  final String Name;
  final String phone;
  ContactModel({required this.Name, required this.phone});
  factory ContactModel.fromMap(Map<String, dynamic> json)
  {
    return ContactModel(Name: json['name'], phone: json['phone']);
  }
  Map<String, dynamic> toMap(){
    return {
      "name": Name,
      "phone": phone
    };
  }
}


List<ContactModel> contactList = [
  ContactModel(Name: "John Doe", phone: "+880 1711-111111"),
  ContactModel(Name: "Jane Smith", phone: "+880 1812-222222"),
  ContactModel(Name: "Michael Johnson", phone: "+880 1913-333333"),
  ContactModel(Name: "Emily Davis", phone: "+880 1614-444444"),
  ContactModel(Name: "Robert Brown", phone: "+880 1515-555555"),
  ContactModel(Name: "Linda Wilson", phone: "+880 1316-666666"),
  ContactModel(Name: "William Taylor", phone: "+880 1417-777777"),
  ContactModel(Name: "Barbara Miller", phone: "+880 1718-888888"),
  ContactModel(Name: "Richard Moore", phone: "+880 1819-999999"),
  ContactModel(Name: "Susan Thomas", phone: "+880 1910-000000"),
  ContactModel(Name: "Joseph Anderson", phone: "+880 1611-223344"),
  ContactModel(Name: "Jessica Jackson", phone: "+880 1512-334455"),
  ContactModel(Name: "Thomas White", phone: "+880 1313-445566"),
  ContactModel(Name: "Sarah Harris", phone: "+880 1414-556677"),
  ContactModel(Name: "Charles Martin", phone: "+880 1715-667788"),
  ContactModel(Name: "Karen Thompson", phone: "+880 1816-778899"),
  ContactModel(Name: "Christopher Garcia", phone: "+880 1917-889900"),
  ContactModel(Name: "Nancy Martinez", phone: "+880 1618-990011"),
  ContactModel(Name: "Daniel Robinson", phone: "+880 1519-001122"),
  ContactModel(Name: "Lisa Clark", phone: "+880 1310-112233"),
];