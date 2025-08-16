import 'package:flutter/material.dart';

class FindJobsScreen extends StatefulWidget {
  const FindJobsScreen({super.key});

  @override
  State<FindJobsScreen> createState() => _FindJobsScreenState();
}

class _FindJobsScreenState extends State<FindJobsScreen> {
  String selectedLocation = 'All';
  String selectedWorkType = 'All';
  RangeValues priceRange = const RangeValues(500, 2000);

  final List<String> locations = [
    'All',
    'Banjara Hills',
    'Secunderabad',
    'Madhapur',
    'Gachibowli',
    'Kukatpally',
  ];
  final List<String> workTypes = [
    'All',
    'Plumber',
    'Carpenter',
    'Electrician',
    'Painter',
    'Cleaner',
  ];

  final List<Map<String, dynamic>> jobs = [
    {
      'client': 'Anita Verma',
      'work': 'Plumbing Leak Fix',
      'price': 800,
      'address': 'Secunderabad',
      'type': 'Plumber',
    },
    {
      'client': 'Ravi Kumar',
      'work': 'Electrical Wiring',
      'price': 1200,
      'address': 'Madhapur',
      'type': 'Electrician',
    },
    {
      'client': 'Sunita Rao',
      'work': 'Wall Painting',
      'price': 2000,
      'address': 'Gachibowli',
      'type': 'Painter',
    },
    {
      'client': 'Vikram Singh',
      'work': 'Carpentry Repair',
      'price': 1500,
      'address': 'Banjara Hills',
      'type': 'Carpenter',
    },
    {
      'client': 'Priya Sharma',
      'work': 'Bathroom Cleaning',
      'price': 700,
      'address': 'Kukatpally',
      'type': 'Cleaner',
    },
    {
      'client': 'Rahul Mehta',
      'work': 'Kitchen Sink Fix',
      'price': 900,
      'address': 'Secunderabad',
      'type': 'Plumber',
    },
    {
      'client': 'Asha Reddy',
      'work': 'Ceiling Fan Install',
      'price': 1100,
      'address': 'Madhapur',
      'type': 'Electrician',
    },
  ];

  List<Map<String, dynamic>> get filteredJobs {
    return jobs.where((job) {
      final matchesLocation = selectedLocation == 'All' || job['address'] == selectedLocation;
      final matchesType = selectedWorkType == 'All' || job['type'] == selectedWorkType;
      final matchesPrice = job['price'] >= priceRange.start && job['price'] <= priceRange.end;
      return matchesLocation && matchesType && matchesPrice;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
  // Removed unused isSmallScreen variable
    return Scaffold(
      appBar: AppBar(
        title: const Text('Find Opportunities'),
        backgroundColor: const Color(0xFF547DCD),
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              children: [
                // Location filter
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: selectedLocation,
                    items: locations.map((loc) => DropdownMenuItem(
                      value: loc,
                      child: Text(loc),
                    )).toList(),
                    onChanged: (val) => setState(() => selectedLocation = val!),
                    decoration: const InputDecoration(
                      labelText: 'Location',
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                // Work type filter
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: selectedWorkType,
                    items: workTypes.map((type) => DropdownMenuItem(
                      value: type,
                      child: Text(type),
                    )).toList(),
                    onChanged: (val) => setState(() => selectedWorkType = val!),
                    decoration: const InputDecoration(
                      labelText: 'Work Type',
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                const Text('Price Range:'),
                Expanded(
                  child: RangeSlider(
                    values: priceRange,
                    min: 500,
                    max: 2000,
                    divisions: 15,
                    labels: RangeLabels('₹${priceRange.start.round()}', '₹${priceRange.end.round()}'),
                    onChanged: (values) => setState(() => priceRange = values),
                    activeColor: const Color(0xFF547DCD),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              itemCount: filteredJobs.length,
              itemBuilder: (context, idx) {
                final job = filteredJobs[idx];
                return Card(
                  margin: const EdgeInsets.only(bottom: 14),
                  elevation: 3,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const CircleAvatar(
                              backgroundColor: Color(0xFF547DCD),
                              child: Icon(Icons.person, color: Colors.white),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Client: ${job['client']}', style: const TextStyle(fontWeight: FontWeight.bold)),
                                  Text('Work: ${job['work']}'),
                                  Text('Price: ₹${job['price']}'),
                                  Text('Address: ${job['address']}'),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                              ),
                              child: const Text('Accept'),
                            ),
                            const SizedBox(width: 8),
                            ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.red,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                              ),
                              child: const Text('Reject'),
                            ),
                            const SizedBox(width: 8),
                            ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blue,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                              ),
                              child: const Text('Negotiate'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
