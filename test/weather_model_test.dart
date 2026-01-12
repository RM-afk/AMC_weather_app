
import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app/models/weather.dart';

void main() {
  group('Weather.fromJson', () {
    test('should correctly parse a JSON response from OpenWeatherMap', () {
      // 1. Arrange
      final Map<String, dynamic> jsonResponse = {
        "coord": {
          "lon": 120.9822,
          "lat": 14.6042
        },
        "weather": [
          {
            "id": 801,
            "main": "Clouds",
            "description": "few clouds",
            "icon": "02d"
          }
        ],
        "base": "stations",
        "main": {
          "temp": 30.21,
          "feels_like": 36.21,
          "temp_min": 30.21,
          "temp_max": 30.21,
          "pressure": 1008,
          "humidity": 66
        },
        "visibility": 10000,
        "wind": {
          "speed": 4.12,
          "deg": 100
        },
        "clouds": {
          "all": 20
        },
        "dt": 1715752467,
        "sys": {
          "type": 1,
          "id": 8160,
          "country": "PH",
          "sunrise": 1715722342,
          "sunset": 1715768132
        },
        "timezone": 28800,
        "id": 1701668,
        "name": "Manila",
        "cod": 200
      };

      // 2. Act
      final result = Weather.fromJson(jsonResponse);

      // 3. Assert
      expect(result.city, 'Manila');
      expect(result.temperature, 30.21);
      expect(result.description, 'Clouds');
      expect(result.humidity, 66);
      expect(result.windSpeed, 4.12);
    });
  });
}
