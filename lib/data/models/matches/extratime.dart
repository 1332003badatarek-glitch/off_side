import 'package:collection/collection.dart';

class Extratime {
	dynamic home;
	dynamic away;

	Extratime({this.home, this.away});

	factory Extratime.fromJson(Map<String, dynamic> json) => Extratime(
				home: json['home'],
				away: json['away'],
			);

	Map<String, dynamic> toJson() => {
				if (home != null) 'home': home,
				if (away != null) 'away': away,
			};

	@override
	bool operator ==(Object other) {
		if (identical(other, this)) return true;
		if (other is! Extratime) return false;
		final mapEquals = const DeepCollectionEquality().equals;
		return mapEquals(other.toJson(), toJson());
	}

	@override
	int get hashCode => home.hashCode ^ away.hashCode;
}
