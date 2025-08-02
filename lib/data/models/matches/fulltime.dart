import 'package:collection/collection.dart';

class Fulltime {
	num? home;
	num? away;

	Fulltime({this.home, this.away});

	factory Fulltime.fromJson(Map<String, dynamic> json) => Fulltime(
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
		if (other is! Fulltime) return false;
		final mapEquals = const DeepCollectionEquality().equals;
		return mapEquals(other.toJson(), toJson());
	}

	@override
	int get hashCode => home.hashCode ^ away.hashCode;
}
