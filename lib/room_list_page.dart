
import 'package:flutter/material.dart';
import 'room_type.dart';

class RoomListPage extends StatefulWidget {
  final RoomType preferredRoom;
  final int guestCount;
  final String checkIn;

  const RoomListPage({
    super.key,
    required this.preferredRoom,
    required this.guestCount,
    required this.checkIn,
  });

  @override
  State<RoomListPage> createState() => _RoomListPageState();
}

class _RoomListPageState extends State<RoomListPage> {
  final List<RoomType> roomTypes = [
    RoomType.single,
    RoomType.double,
    RoomType.family,
  ];

  late List<bool> expanded;

  @override
  void initState() {
    super.initState();

    expanded = roomTypes
        .map((room) => room == widget.preferredRoom)
        .toList();
  }

  String getRoomDescription(RoomType room) {
    switch (room) {
      case RoomType.single:
        return 'One single bed, suitable for one guest.';
      case RoomType.double:
        return 'One double bed, suitable for two guests.';
      case RoomType.family:
        return 'Multiple beds, suitable for families.';
    }
  }

  int getRoomPrice(RoomType room) {
    switch (room) {
      case RoomType.single:
        return 120;
      case RoomType.double:
        return 180;
      case RoomType.family:
        return 280;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Choose Your Room'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Available Rooms',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text('Check-in Date: ${widget.checkIn}'),
            Text('Number of Guests: ${widget.guestCount}'),

            const SizedBox(height: 20),

            ExpansionPanelList(
              expansionCallback: (index, isExpanded) {
                setState(() {
                  expanded[index] = isExpanded;
                });
              },
              children: List.generate(roomTypes.length, (index) {
                final room = roomTypes[index];

                return ExpansionPanel(
                  isExpanded: expanded[index],
                  headerBuilder: (context, isExpanded) {
                    return ListTile(
                      title: Text(
                        room.displayName,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Text(
                        'RM${getRoomPrice(room)} / night',
                      ),
                    );
                  },
                  body: ListTile(
                    title: Text(getRoomDescription(room)),
                    trailing: const Icon(
                      Icons.hotel,
                      color: Colors.teal,
                    ),
                  ),
                );
              }),
            ),

            const SizedBox(height: 20),

            Text(
              'Your preferred room: '
              '${widget.preferredRoom.displayName}',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
