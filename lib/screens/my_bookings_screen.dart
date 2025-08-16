import 'package:flutter/material.dart';

class MyBookingsScreen extends StatelessWidget {
  const MyBookingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy data for demonstration
    final List<Map<String, dynamic>> upcomingJobs = [
      {
        'title': 'Plumbing at Banjara Hills',
        'date': '2025-08-16',
        'time': '10:00 AM',
        'price': '₹1,500',
        'customer': 'Ravi Kumar',
        'phone': '+91 98765 43210',
        'status': 'Accepted',
      },
      {
        'title': 'AC Repair at Gachibowli',
        'date': '2025-08-20',
        'time': '2:00 PM',
        'price': '₹1,200',
        'customer': 'Priya Singh',
        'phone': '+91 91234 56789',
        'status': 'Accepted',
      },
    ];

    final List<Map<String, dynamic>> pastJobs = [
      {
        'title': 'Electrical at Jubilee Hills',
        'date': '2025-08-10',
        'time': '4:00 PM',
        'price': '₹2,000',
        'customer': 'Amit Sharma',
        'phone': '+91 99887 66554',
        'status': 'Completed',
      },
      {
        'title': 'Painting at Madhapur',
        'date': '2025-07-30',
        'time': '11:00 AM',
        'price': '₹3,000',
        'customer': 'Sunita Rao',
        'phone': '+91 90000 12345',
        'status': 'Completed',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Bookings'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // Upcoming Jobs Section
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
            child: const Text(
              'Upcoming Jobs',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          ...upcomingJobs.map((job) => Card(
                elevation: 2,
                margin: const EdgeInsets.only(bottom: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: Colors.blue.shade100,
                            child: const Icon(Icons.schedule, color: Colors.blue),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(job['title'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                                const SizedBox(height: 2),
                                Text('${job['date']} at ${job['time']}', style: const TextStyle(fontSize: 14, color: Colors.black54)),
                                Text('Customer: ${job['customer']}', style: const TextStyle(fontSize: 13, color: Colors.black54)),
                              ],
                            ),
                          ),
                          Text(job['price'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          ElevatedButton.icon(
                            icon: const Icon(Icons.phone, size: 18),
                            label: const Text('Call'),
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                              textStyle: const TextStyle(fontSize: 14),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                            ),
                          ),
                          const SizedBox(width: 8),
                          OutlinedButton.icon(
                            icon: const Icon(Icons.schedule, size: 18),
                            label: const Text('Reschedule'),
                            onPressed: () {},
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.blue,
                              side: const BorderSide(color: Colors.blue),
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                              textStyle: const TextStyle(fontSize: 14),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              )),
          const SizedBox(height: 24),
          // Past Jobs Section
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
            child: const Text(
              'Past Jobs',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          ...pastJobs.map((job) => Card(
                elevation: 1,
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.grey.shade200,
                    child: const Icon(Icons.check_circle, color: Colors.grey),
                  ),
                  title: Text(job['title'], style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('${job['date']} at ${job['time']}', style: const TextStyle(fontSize: 14, color: Colors.black54)),
                      Text('Customer: ${job['customer']}', style: const TextStyle(fontSize: 13, color: Colors.black54)),
                    ],
                  ),
                  trailing: Text(job['price'], style: const TextStyle(fontWeight: FontWeight.bold)),
                  isThreeLine: true,
                  contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                ),
              )),
        ],
      ),
    );
  }
}