class Planet {
  const Planet({
    required this.name,
    required this.tagline,
    required this.about,
    required this.facts,
  });

  final String name;
  final String tagline;
  final String about;
  final Map<String, String> facts;

  String get headline => '$name: $tagline';
  String get image => 'assets/images/${name.toLowerCase()}.png';
  String get model => 'assets/models/${name.toLowerCase()}.glb';
}

const planets = <Planet>[
  Planet(
    name: 'Mercury',
    tagline: 'The Swift Planet',
    about: 'Mercury is the smallest planet and the closest to the Sun. Its rocky surface is covered in craters. With almost no atmosphere to hold heat, it swings from scorching days to freezing nights.',
    facts: {
      'Distance from Sun (km)': '57909227',
      'Length of Day (hours)': '1407.6',
      'Orbital Period (Earth years)': '0.24',
      'Radius (km)': '2439.7',
      'Mass (kg)': '3.301 × 10²³',
      'Gravity (m/s²)': '3.7',
      'Surface Area (km²)': '7.48 × 10⁷',
    },
  ),
  Planet(
    name: 'Venus',
    tagline: 'Earth\'s Cloudy Twin',
    about: 'Venus is close to Earth in size but very different. A thick carbon dioxide atmosphere traps heat, making it the hottest planet. It spins very slowly, in the opposite direction to most planets.',
    facts: {
      'Distance from Sun (km)': '108209475',
      'Length of Day (hours)': '5832.5',
      'Orbital Period (Earth years)': '0.62',
      'Radius (km)': '6051.8',
      'Mass (kg)': '4.867 × 10²⁴',
      'Gravity (m/s²)': '8.87',
      'Surface Area (km²)': '4.60 × 10⁸',
    },
  ),
  Planet(
    name: 'Earth',
    tagline: 'Our Blue Marble',
    about: 'Earth is the only known planet in the universe that supports life. Its unique combination of factors, including liquid water, a breathable atmosphere, and a suitable distance from the Sun, has created the ideal conditions for the development of complex organisms. Earth\'s magnetic field protects it from harmful solar radiation, and its atmosphere helps to regulate temperature and weather patterns.',
    facts: {
      'Distance from Sun (km)': '149598026',
      'Length of Day (hours)': '23.93',
      'Orbital Period (Earth years)': '1',
      'Radius (km)': '6371',
      'Mass (kg)': '5.972 × 10²⁴',
      'Gravity (m/s²)': '9.81',
      'Surface Area (km²)': '5.10 × 10⁸',
    },
  ),
  Planet(
    name: 'Mars',
    tagline: 'The Red Planet',
    about: 'Mars gets its colour from iron oxide on its surface. It has a thin atmosphere, polar ice caps, the tallest volcano in the solar system and a vast canyon system.',
    facts: {
      'Distance from Sun (km)': '227943824',
      'Length of Day (hours)': '24.62',
      'Orbital Period (Earth years)': '1.88',
      'Radius (km)': '3389.5',
      'Mass (kg)': '6.417 × 10²³',
      'Gravity (m/s²)': '3.72',
      'Surface Area (km²)': '1.45 × 10⁸',
    },
  ),
  Planet(
    name: 'Jupiter',
    tagline: 'The Gas Giant',
    about: 'Jupiter is the largest planet, made mostly of hydrogen and helium. Its bands are clouds driven by powerful winds, and the Great Red Spot is a storm wider than Earth.',
    facts: {
      'Distance from Sun (km)': '778340821',
      'Length of Day (hours)': '9.93',
      'Orbital Period (Earth years)': '11.86',
      'Radius (km)': '69911',
      'Mass (kg)': '1.898 × 10²⁷',
      'Gravity (m/s²)': '24.79',
      'Surface Area (km²)': '6.14 × 10¹⁰',
    },
  ),
  Planet(
    name: 'Saturn',
    tagline: 'The Ringed Wonder',
    about: 'Saturn is a gas giant famous for its bright rings, made of countless pieces of ice and rock. It is less dense than water.',
    facts: {
      'Distance from Sun (km)': '1426666422',
      'Length of Day (hours)': '10.66',
      'Orbital Period (Earth years)': '29.46',
      'Radius (km)': '58232',
      'Mass (kg)': '5.683 × 10²⁶',
      'Gravity (m/s²)': '10.44',
      'Surface Area (km²)': '4.27 × 10¹⁰',
    },
  ),
  Planet(
    name: 'Uranus',
    tagline: 'The Sideways Ice Giant',
    about: 'Uranus is an ice giant tipped so far over that it orbits on its side. Methane in its atmosphere gives it a blue-green colour.',
    facts: {
      'Distance from Sun (km)': '2870658186',
      'Length of Day (hours)': '17.24',
      'Orbital Period (Earth years)': '84.01',
      'Radius (km)': '25362',
      'Mass (kg)': '8.681 × 10²⁵',
      'Gravity (m/s²)': '8.69',
      'Surface Area (km²)': '8.08 × 10⁹',
    },
  ),
  Planet(
    name: 'Neptune',
    tagline: 'The Windy Blue World',
    about: 'Neptune is the farthest planet from the Sun. It is a cold, deep blue ice giant with the fastest winds measured on any planet.',
    facts: {
      'Distance from Sun (km)': '4498396441',
      'Length of Day (hours)': '16.11',
      'Orbital Period (Earth years)': '164.8',
      'Radius (km)': '24622',
      'Mass (kg)': '1.024 × 10²⁶',
      'Gravity (m/s²)': '11.15',
      'Surface Area (km²)': '7.62 × 10⁹',
    },
  ),
];
