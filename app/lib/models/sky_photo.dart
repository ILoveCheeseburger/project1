class SkyPhoto {
  final int id; // 사진 번호
  final String imageUrl; // 사진 주소
  final String author; // 올린 사람 이름
  final String placeName; // 찍은 곳 이름
  final double lat; // 위도
  final double lng; // 경도

  const SkyPhoto({
    required this.id,
    required this.imageUrl,
    required this.author,
    required this.placeName,
    required this.lat,
    required this.lng,
  });
}
