from fastapi import FastAPI, HTTPException

app = FastAPI()

fake_photos = [
    {
        "id": 1,
        "imageUrl": 'https://picsum.photos/seed/sky1/600/800',
        "author": '서현',
        "placeName" : "한강 반포",
        "lat" : 37.5100,
        "lng" : 126.9960,
    },

    {
        "id": 2,
        "imageUrl": 'https://picsum.photos/seed/sky2/600/800',
        "author": '서현',
        "placeName" : "수원 화성",
        "lat" : 37.267418,
        "lng" : 126.999746,
    },

    {
        "id": 3,
        "imageUrl": 'https://picsum.photos/seed/sky3/600/800',
        "author": '인직',
        "placeName" : "울산 시청",
        "lat" : 35.538371,
        "lng" : 129.312406,
    }

]


@app.get("/")
def read_root():
    return {"message": "Hello, sky!"}

@app.get("/photos")
def get_photos():
    return fake_photos

@app.get("/photos/{photo_id}")
def get_photo(photo_id: int):
    for photo in fake_photos:
        if photo["id"] == photo_id:
            return photo

    raise HTTPException(status_code=404, detail="Photo not found")