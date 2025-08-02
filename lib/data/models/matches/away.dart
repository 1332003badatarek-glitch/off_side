import 'package:collection/collection.dart';

class Away {
	num? id;
	String? name;
	String? logo;
	bool? winner;

	Away({this.id, this.name, this.logo, this.winner});

	factory Away.fromJson(Map<String, dynamic> json) => Away(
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
		if (other is! Away) return false;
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
