import 'package:collection/collection.dart';

class League {
	num? id;
	String? name;
	String? country;
	String? logo;
	String? flag;
	num? season;
	String? round;
	bool? standings;

	League({
		this.id, 
		this.name, 
		this.country, 
		this.logo, 
		this.flag, 
		this.season, 
		this.round, 
		this.standings, 
	});

	factory League.fromJson(Map<String, dynamic> json) => League(
				id: num.tryParse(json['id'].toString()),
				name: json['name']?.toString(),
				country: json['country']?.toString(),
				logo: json['logo']?.toString(),
				flag: json['flag']?.toString(),
				season: num.tryParse(json['season'].toString()),
				round: json['round']?.toString(),
				standings: json['standings']?.toString().contains("true"),
			);

	Map<String, dynamic> toJson() => {
				if (id != null) 'id': id,
				if (name != null) 'name': name,
				if (country != null) 'country': country,
				if (logo != null) 'logo': logo,
				if (flag != null) 'flag': flag,
				if (season != null) 'season': season,
				if (round != null) 'round': round,
				if (standings != null) 'standings': standings,
			};

	@override
	bool operator ==(Object other) {
		if (identical(other, this)) return true;
		if (other is! League) return false;
		final mapEquals = const DeepCollectionEquality().equals;
		return mapEquals(other.toJson(), toJson());
	}

	@override
	int get hashCode =>
			id.hashCode ^
			name.hashCode ^
			country.hashCode ^
			logo.hashCode ^
			flag.hashCode ^
			season.hashCode ^
			round.hashCode ^
			standings.hashCode;
}
