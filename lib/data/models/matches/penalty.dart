import 'package:collection/collection.dart';

class Penalty {
	dynamic home;
	dynamic away;

	Penalty({this.home, this.away});

	factory Penalty.fromJson(Map<String, dynamic> json) => Penalty(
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
		if (other is! Penalty) return false;
		final mapEquals = const DeepCollectionEquality().equals;
		return mapEquals(other.toJson(), toJson());
	}

	@override
	int get hashCode => home.hashCode ^ away.hashCode;
}
