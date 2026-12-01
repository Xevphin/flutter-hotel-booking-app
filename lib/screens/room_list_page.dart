import 'package:flutter/material.dart';

class RoomItem {
  final String name;
  final String type;
  final double price;
  final String shortDesc;
  final String fullDetails;
  final String imageUrl;
  final List<String> facilities;
  bool isExpanded;

  RoomItem({
    required this.name,
    required this.type,
    required this.price,
    required this.shortDesc,
    required this.fullDetails,
    required this.imageUrl,
    required this.facilities,
    this.isExpanded = false,
  });
}

class RoomListPage extends StatefulWidget {
  const RoomListPage({super.key});

  @override
  State<RoomListPage> createState() => _RoomListPageState();
}

class _RoomListPageState extends State<RoomListPage> {
  // 1. Slider State
  double _maxPrice = 600.0;

  // 2. RadioGroup State
  String _selectedRoomType = 'All';

  // 3. Checkbox State
  final Map<String, bool> _selectedFacilities = {
    'Wi-Fi': true,
    'Breakfast': false,
    'Parking': false,
    'Swimming Pool': false,
  };

  // 4. Room Data for ExpansionPanelList
  final List<RoomItem> _rooms = [
    RoomItem(
      name: 'Cozy City Standard',
      type: 'Standard',
      price: 180.0,
      shortDesc: 'Comfortable queen room with skyline view.',
      fullDetails: 'Size: 28 sqm • Bed: 1 Queen Bed • Max Guests: 2.\nIncludes rain shower, 43-inch smart TV, work desk, and complimentary bottled water.',
      imageUrl: 'https://images.unsplash.com/photo-1631049307264-da0ec9d70304?auto=format&fit=crop&w=800&q=80',
      facilities: ['Wi-Fi', 'Parking'],
      isExpanded: true,
    ),
    RoomItem(
      name: 'Riverfront Deluxe King',
      type: 'Deluxe',
      price: 320.0,
      shortDesc: 'Spacious king room overlooking the river.',
      fullDetails: 'Size: 42 sqm • Bed: 1 King Bed • Max Guests: 2 Adults, 1 Child.\nIncludes private balcony, bathtub, espresso machine, and pool access.',
      imageUrl: 'https://images.unsplash.com/photo-1590490360182-c33d57733427?auto=format&fit=crop&w=800&q=80',
      facilities: ['Wi-Fi', 'Breakfast', 'Swimming Pool'],
    ),
    RoomItem(
      name: 'Aurelia Executive Suite',
      type: 'Suite',
      price: 520.0,
      shortDesc: 'Luxury two-room suite with panoramic views.',
      fullDetails: 'Size: 68 sqm • Bed: 1 Super King Bed + Living Lounge • Max Guests: 4.\nIncludes VIP lounge access, butler service, jacuzzi, and all hotel facilities.',
      imageUrl: 'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?auto=format&fit=crop&w=800&q=80',
      facilities: ['Wi-Fi', 'Breakfast', 'Parking', 'Swimming Pool'],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final filteredRooms = _rooms.where((room) {
      final matchesPrice = room.price <= _maxPrice;
      final matchesType =
          _selectedRoomType == 'All' || room.type == _selectedRoomType;
      return matchesPrice && matchesType;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Available Rooms')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Filter Controls Card
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // SLIDER: Price Preference
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Max Price / Night',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1B365D),
                          ),
                        ),
                        Text(
                          'RM ${_maxPrice.round()}',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: Color(0xFFD97706),
                          ),
                        ),
                      ],
                    ),
                    Slider(
                      value: _maxPrice,
                      min: 150,
                      max: 600,
                      divisions: 9,
                      activeColor: const Color(0xFF1B365D),
                      label: 'RM ${_maxPrice.round()}',
                      onChanged: (value) {
                        setState(() => _maxPrice = value);
                      },
                    ),
                    const Divider(),

                    // RADIO GROUP: Room Type (Modern Flutter API)
                    const Text(
                      'Room Type',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1B365D),
                      ),
                    ),
                    RadioGroup<String>(
                      groupValue: _selectedRoomType,
                      onChanged: (String? value) {
                        if (value != null) {
                          setState(() => _selectedRoomType = value);
                        }
                      },
                      child: Wrap(
                        spacing: 4,
                        children: ['All', 'Standard', 'Deluxe', 'Suite']
                            .map(
                              (type) => Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Radio<String>(
                                    value: type,
                                    activeColor: const Color(0xFF1B365D),
                                  ),
                                  Text(type),
                                ],
                              ),
                            )
                            .toList(),
                      ),
                    ),
                    const Divider(),

                    // CHECKBOXES: Additional Facilities
                    const Text(
                      'Additional Facilities',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1B365D),
                      ),
                    ),
                    Wrap(
                      spacing: 8,
                      children: _selectedFacilities.keys.map((facility) {
                        return Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Checkbox(
                              value: _selectedFacilities[facility],
                              activeColor: const Color(0xFFD97706),
                              onChanged: (bool? value) {
                                setState(() {
                                  _selectedFacilities[facility] =
                                      value ?? false;
                                });
                              },
                            ),
                            Text(facility),
                          ],
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // EXPANSION PANEL LIST: Room Cards
            Text(
              'Rooms Found (${filteredRooms.length})',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1B365D),
              ),
            ),
            const SizedBox(height: 10),

            ExpansionPanelList(
              elevation: 2,
              expandedHeaderPadding: const EdgeInsets.symmetric(vertical: 4),
              expansionCallback: (int index, bool isExpanded) {
                setState(() {
                  filteredRooms[index].isExpanded = isExpanded;
                });
              },
              children: filteredRooms.map<ExpansionPanel>((RoomItem room) {
                return ExpansionPanel(
                  canTapOnHeader: true,
                  isExpanded: room.isExpanded,
                  headerBuilder: (BuildContext context, bool isExpanded) {
                    return ListTile(
                      contentPadding: const EdgeInsets.all(12),
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          room.imageUrl,
                          width: 64,
                          height: 64,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              Container(
                                width: 64,
                                height: 64,
                                color: Colors.grey.shade300,
                                child: const Icon(Icons.bed),
                              ),
                        ),
                      ),
                      title: Text(
                        room.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1B365D),
                        ),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(room.shortDesc),
                          const SizedBox(height: 4),
                          Text(
                            'RM ${room.price.toStringAsFixed(0)} / night • ${room.type}',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Color(0xFFD97706),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                  body: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Divider(),
                        Text(
                          room.fullDetails,
                          style: TextStyle(
                            color: Colors.grey.shade800,
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 6,
                          children: room.facilities
                              .map(
                                (f) => Chip(
                                  label: Text(
                                    f,
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                  backgroundColor: const Color(0xFF1B365D)
                                      .withValues(alpha: 0.08),
                                ),
                              )
                              .toList(),
                        ),
                        const SizedBox(height: 12),
                        ElevatedButton(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Selected ${room.name} (UI Demo Only)',
                                ),
                              ),
                            );
                          },
                          child: const Text('Select Room'),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
