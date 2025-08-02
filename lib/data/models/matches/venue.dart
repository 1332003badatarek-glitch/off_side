import 'package:collection/collection.dart';

class Venue {
	num? id;
	String? name;
	String? city;

	Venue({this.id, this.name, this.city});

	factory Venue.fromJson(Map<String, dynamic> json) => Venue(
				id: num.tryParse(json['id'].toString()),
				name: json['name']?.toString(),
				city: json['city']?.toString(),
			);

	Map<String, dynamic> toJson() => {
				if (id != null) 'id': id,
				if (name != null) 'name': name,
				if (city != null) 'city': city,
			};

	@override
	bool operator ==(Object other) {
		if (identical(other, this)) return true;
		if (other is! Venue) return false;
		final mapEquals = const DeepCollectionEquality().equals;
		return mapEquals(other.toJson(), toJson());
	}

	@override
	int get hashCode => id.hashCode ^ name.hashCode ^ city.hashCode;
}
