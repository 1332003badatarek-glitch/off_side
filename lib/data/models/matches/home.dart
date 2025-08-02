import 'package:collection/collection.dart';

class Home {
	num? id;
	String? name;
	String? logo;
	bool? winner;

	Home({this.id, this.name, this.logo, this.winner});

	factory Home.fromJson(Map<String, dynamic> json) => Home(
				id: num.tryParse(json['id'].toString()),
				name: json['name']?.toString(),
				logo: json['logo']?.toString(),
				winner: json['winner']?.toString().contains("true"),
			);

	Map<String, dynamic> toJson() => {
				if (id != null) 'id': id,
				if (name != null) 'name': name,
				if (logo != null) 'logo': logo,
				if (winner != null) 'winner': winner,
			};

	@override
	bool operator ==(Object other) {
		if (identical(other, this)) return true;
		if (other is! Home) return false;
		final mapEquals = const DeepCollectionEquality().equals;
		return mapEquals(other.toJson(), toJson());
	}

	@override
	int get hashCode =>
			id.hashCode ^
			name.hashCode ^
			logo.hashCode ^
			winner.hashCode;
}
