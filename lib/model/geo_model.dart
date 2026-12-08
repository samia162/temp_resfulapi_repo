import 'dart:convert';

// ignore_for_file: public_member_api_docs, sort_constructors_first
class GeoModel {
  String lng;
  String lat;
  GeoModel({
    required this.lng,
    required this.lat
  });

  GeoModel copyWith({String? lng, String? lat}) {
    return GeoModel(
      lng: lng ?? this.lng,
      lat: lat ?? this.lat,
      
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lng': lng,
      'lat': lat,
    };
  }

  factory GeoModel.fromMap(Map<String, dynamic> map) {
    return GeoModel(
      lng: map['lng'] as String,
      lat: map['lat'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory GeoModel.fromJson(String source) =>
      GeoModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() =>
      'GeoModel(lng: $lng ,lat: $lat)';

  @override
  bool operator ==(covariant GeoModel other) {
    if (identical(this, other)) return true;

    return other.lng == lng &&
        other.lat == lat;
  }

  @override
  int get hashCode =>
      lng.hashCode ^ lat.hashCode ;
}
