import 'package:collection/collection.dart';

class Periods {
	num? first;
	num? second;

	Periods({this.first, this.second});

	factory Periods.fromJson(Map<String, dynamic> json) => Periods(
				first: num.tryParse(json['first'].toString()),
				second: num.tryParse(json['second'].toString()),
			);

	Map<String, dynamic> toJson() => {
				if (first != null) 'first': first,
				if (second != null) 'second': second,
			};

	@override
	bool operator ==(Object other) {
		if (identical(other, this)) return true;
		if (other is! Periods) return false;
		final mapEquals = const DeepCollectionEquality().equals;
		return mapEquals(other.toJson(), toJson());
	}

	@override
	int get hashCode => first.hashCode ^ second.hashCode;
}
