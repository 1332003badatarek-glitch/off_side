import 'package:collection/collection.dart';

class Status {
	String? long;
	String? short;
	num? elapsed;
	num? extra;

	Status({this.long, this.short, this.elapsed, this.extra});

	factory Status.fromJson(Map<String, dynamic> json) => Status(
				long: json['long']?.toString(),
				short: json['short']?.toString(),
				elapsed: num.tryParse(json['elapsed'].toString()),
				extra: num.tryParse(json['extra'].toString()),
			);

	Map<String, dynamic> toJson() => {
				if (long != null) 'long': long,
				if (short != null) 'short': short,
				if (elapsed != null) 'elapsed': elapsed,
				if (extra != null) 'extra': extra,
			};

	@override
	bool operator ==(Object other) {
		if (identical(other, this)) return true;
		if (other is! Status) return false;
		final mapEquals = const DeepCollectionEquality().equals;
		return mapEquals(other.toJson(), toJson());
	}

	@override
	int get hashCode =>
			long.hashCode ^
			short.hashCode ^
			elapsed.hashCode ^
			extra.hashCode;
}
