import 'package:collection/collection.dart';

import 'extratime.dart';
import 'fulltime.dart';
import 'halftime.dart';
import 'penalty.dart';

class Score {
	Halftime? halftime;
	Fulltime? fulltime;
	Extratime? extratime;
	Penalty? penalty;

	Score({this.halftime, this.fulltime, this.extratime, this.penalty});

	factory Score.fromJson(Map<String, dynamic> json) => Score(
				halftime: json['halftime'] == null
						? null
						: Halftime.fromJson(Map<String, dynamic>.from(json['halftime'])),
				fulltime: json['fulltime'] == null
						? null
						: Fulltime.fromJson(Map<String, dynamic>.from(json['fulltime'])),
				extratime: json['extratime'] == null
						? null
						: Extratime.fromJson(Map<String, dynamic>.from(json['extratime'])),
				penalty: json['penalty'] == null
						? null
						: Penalty.fromJson(Map<String, dynamic>.from(json['penalty'])),
			);

	Map<String, dynamic> toJson() => {
				if (halftime != null) 'halftime': halftime?.toJson(),
				if (fulltime != null) 'fulltime': fulltime?.toJson(),
				if (extratime != null) 'extratime': extratime?.toJson(),
				if (penalty != null) 'penalty': penalty?.toJson(),
			};

	@override
	bool operator ==(Object other) {
		if (identical(other, this)) return true;
		if (other is! Score) return false;
		final mapEquals = const DeepCollectionEquality().equals;
		return mapEquals(other.toJson(), toJson());
	}

	@override
	int get hashCode =>
			halftime.hashCode ^
			fulltime.hashCode ^
			extratime.hashCode ^
			penalty.hashCode;
}
