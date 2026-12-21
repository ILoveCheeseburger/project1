import '../models/sky_photo.dart';

const fakePhotos = <SkyPhoto>[
  SkyPhoto(
    id: 1,
    imageUrl: 'https://picsum.photos/seed/sky1/600/800',
    author: '서현',
    placeName: '한강 반포',
    lat: 37.5100,
    lng: 126.9960,
  ),
  SkyPhoto(
    id: 2,
    imageUrl: 'https://picsum.photos/seed/sky2/600/800',
    author: '서현',
    placeName: '수원 화성',
    lat: 37.267418,
    lng: 126.999746,
  ),
  SkyPhoto(
    id: 3,
    imageUrl: 'https://picsum.photos/seed/sky3/600/800',
    author: '인직',
    placeName: '울산 시청',
    lat: 35.538371,
    lng: 129.312406,
  ),
];

SkyPhoto? findPhotoById(int id) {
  for (final photo in fakePhotos) {
    if (photo.id == id) {
      return photo; // 찾았으면 바로 돌려주고 끝
    }
  }
  return null; // 끝까지 돌았는데 없으면 null
}
