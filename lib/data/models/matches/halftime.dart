import 'package:collection/collection.dart';

class Halftime {
	num? home;
	num? away;

	Halftime({this.home, this.away});

	factory Halftime.fromJson(Map<String, dynamic> json) => Halftime(
				home: num.tryParse(json['home'].toString()),
				away: num.tryParse(json['away'].toString()),
			);

	Map<String, dynamic> toJson() => {
				if (home != null) 'home': home,
				if (away != null) 'away': away,
			};

	@override
	bool operator ==(Object other) {
		if (identical(other, this)) return true;
		if (other is! Halftime) return false;
		final mapEquals = const DeepCollectionEquality().equals;
		return mapEquals(other.toJson(), toJson());
	}

	@override
	int get hashCode => home.hashCode ^ away.hashCode;
}
