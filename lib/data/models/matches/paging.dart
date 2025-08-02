import 'package:collection/collection.dart';

class Paging {
	num? current;
	num? total;

	Paging({this.current, this.total});

	factory Paging.fromJson(Map<String, dynamic> json) => Paging(
				current: num.tryParse(json['current'].toString()),
				total: num.tryParse(json['total'].toString()),
			);

	Map<String, dynamic> toJson() => {
				if (current != null) 'current': current,
				if (total != null) 'total': total,
			};

	@override
	bool operator ==(Object other) {
		if (identical(other, this)) return true;
		if (other is! Paging) return false;
		final mapEquals = const DeepCollectionEquality().equals;
		return mapEquals(other.toJson(), toJson());
	}

	@override
	int get hashCode => current.hashCode ^ total.hashCode;
}
