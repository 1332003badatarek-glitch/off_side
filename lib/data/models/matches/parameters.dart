import 'package:collection/collection.dart';

class Parameters {
	String? date;

	Parameters({this.date});

	factory Parameters.fromJson(Map<String, dynamic> json) => Parameters(
				date: json['date']?.toString(),
			);

	Map<String, dynamic> toJson() => {
				if (date != null) 'date': date,
			};

	@override
	bool operator ==(Object other) {
		if (identical(other, this)) return true;
		if (other is! Parameters) return false;
		final mapEquals = const DeepCollectionEquality().equals;
		return mapEquals(other.toJson(), toJson());
	}

	@override
	int get hashCode => date.hashCode;
}
