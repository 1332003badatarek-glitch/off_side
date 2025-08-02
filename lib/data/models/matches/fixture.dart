import 'package:collection/collection.dart';

import 'periods.dart';
import 'status.dart';
import 'venue.dart';

class Fixture {
	num? id;
	String? referee;
	String? timezone;
	String? date;
	num? timestamp;
	Periods? periods;
	Venue? venue;
	Status? status;

	Fixture({
		this.id, 
		this.referee, 
		this.timezone, 
		this.date, 
		this.timestamp, 
		this.periods, 
		this.venue, 
		this.status, 
	});

	factory Fixture.fromJson(Map<String, dynamic> json) => Fixture(
				id: num.tryParse(json['id'].toString()),
				referee: json['referee']?.toString(),
				timezone: json['timezone']?.toString(),
				date: json['date']?.toString(),
				timestamp: num.tryParse(json['timestamp'].toString()),
				periods: json['periods'] == null
						? null
						: Periods.fromJson(Map<String, dynamic>.from(json['periods'])),
				venue: json['venue'] == null
						? null
						: Venue.fromJson(Map<String, dynamic>.from(json['venue'])),
				status: json['status'] == null
						? null
						: Status.fromJson(Map<String, dynamic>.from(json['status'])),
			);

	Map<String, dynamic> toJson() => {
				if (id != null) 'id': id,
				if (referee != null) 'referee': referee,
				if (timezone != null) 'timezone': timezone,
				if (date != null) 'date': date,
				if (timestamp != null) 'timestamp': timestamp,
				if (periods != null) 'periods': periods?.toJson(),
				if (venue != null) 'venue': venue?.toJson(),
				if (status != null) 'status': status?.toJson(),
			};

	@override
	bool operator ==(Object other) {
		if (identical(other, this)) return true;
		if (other is! Fixture) return false;
		final mapEquals = const DeepCollectionEquality().equals;
		return mapEquals(other.toJson(), toJson());
	}

	@override
	int get hashCode =>
			id.hashCode ^
			referee.hashCode ^
			timezone.hashCode ^
			date.hashCode ^
			timestamp.hashCode ^
			periods.hashCode ^
			venue.hashCode ^
			status.hashCode;
}
