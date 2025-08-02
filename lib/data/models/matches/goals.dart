import 'package:collection/collection.dart';

class Goals {
	num? home;
	num? away;

	Goals({this.home, this.away});

	factory Goals.fromJson(Map<String, dynamic> json) => Goals(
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
		if (other is! Goals) return false;
		final mapEquals = const DeepCollectionEquality().equals;
		return mapEquals(other.toJson(), toJson());
	}

	@override
	int get hashCode => home.hashCode ^ away.hashCode;
}
