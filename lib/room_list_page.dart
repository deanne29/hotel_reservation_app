
import 'package:flutter/material.dart';
import 'room_type.dart';
import 'reservation_service.dart';

class RoomListPage extends StatefulWidget {
  final RoomType preferredRoom;
  final int guestCount;
  final String checkIn;
  final String guestName;
  final String phoneNumber;
  final bool breakfast;

  const RoomListPage({
    super.key,
    required this.preferredRoom,
    required this.guestCount,
    required this.checkIn,
    required this.guestName,
    required this.phoneNumber,
    required this.breakfast,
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
  bool _isSaving = false;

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

  Future<void> _confirmReservation() async {
    setState(() {
      _isSaving = true;
    });

    try {
      final price = getRoomPrice(widget.preferredRoom) +
          (widget.breakfast ? 30 : 0);

      await ReservationService().addReservation(
        guestName: widget.guestName,
        hotelName: widget.preferredRoom.displayName,
        checkIn: widget.checkIn,
        checkOut: 'Not specified',
        totalPrice: price.toDouble(),
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Reservation saved successfully!'),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Unable to save reservation: $e'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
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
            Text('Guest Name: ${widget.guestName}'),
            Text('Phone Number: ${widget.phoneNumber}'),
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
            Text(
              'Breakfast: ${widget.breakfast ? "Included" : "Not included"}',
            ),
            const SizedBox(height: 20),
            Text(
              'Total: RM${getRoomPrice(widget.preferredRoom) + (widget.breakfast ? 30 : 0)}',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isSaving ? null : _confirmReservation,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(16),
                ),
                child: _isSaving
                    ? const CircularProgressIndicator(
                        color: Colors.white,
                      )
                    : const Text('Confirm Reservation'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
