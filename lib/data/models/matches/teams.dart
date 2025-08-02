import 'package:collection/collection.dart';

import 'away.dart';
import 'home.dart';

class Teams {
	Home? home;
	Away? away;

	Teams({this.home, this.away});

	factory Teams.fromJson(Map<String, dynamic> json) => Teams(
				home: json['home'] == null
						? null
						: Home.fromJson(Map<String, dynamic>.from(json['home'])),
				away: json['away'] == null
						? null
						: Away.fromJson(Map<String, dynamic>.from(json['away'])),
			);

	Map<String, dynamic> toJson() => {
				if (home != null) 'home': home?.toJson(),
				if (away != null) 'away': away?.toJson(),
			};

	@override
	bool operator ==(Object other) {
		if (identical(other, this)) return true;
		if (other is! Teams) return false;
		final mapEquals = const DeepCollectionEquality().equals;
		return mapEquals(other.toJson(), toJson());
	}

	@override
	int get hashCode => home.hashCode ^ away.hashCode;
}
