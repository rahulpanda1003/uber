import 'dart:math';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'mongo_service.dart';
import 'user_model.dart';
import 'booking_model.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await MongoService.connect();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UCAB',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFF8FAFC), // Slate 50
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2563EB), // Modern Blue
          primary: const Color(0xFF2563EB),
          secondary: const Color(0xFF0EA5E9), // Sky Blue
          surface: Colors.white,
          background: const Color(0xFFF8FAFC),
          onBackground: const Color(0xFF0F172A), // Slate 900
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            color: Color(0xFF0F172A),
            fontSize: 20,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.5,
          ),
          iconTheme: IconThemeData(color: Color(0xFF0F172A)),
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: Colors.grey.shade200),
          ),
          margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 0),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade200),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade200),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFF2563EB), width: 2),
          ),
          labelStyle: TextStyle(color: Colors.grey.shade600),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF2563EB),
            foregroundColor: Colors.white,
            elevation: 0,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: const Color(0xFF2563EB),
            textStyle: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ),
      ),
      home: const AuthScreen(),
    );
  }
}

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 40),
            Text('UCAB', style: Theme.of(context).textTheme.displaySmall?.copyWith(
              fontWeight: FontWeight.w800,
              color: Theme.of(context).colorScheme.primary,
              letterSpacing: -1,
            )),
            const SizedBox(height: 24),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 24),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: TabBar(
                controller: _tabController,
                indicator: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4, offset: const Offset(0, 2)),
                  ],
                ),
                labelColor: Colors.black87,
                unselectedLabelColor: Colors.grey.shade600,
                labelStyle: const TextStyle(fontWeight: FontWeight.w600),
                padding: const EdgeInsets.all(4),
                dividerColor: Colors.transparent,
                tabs: const [
                  Tab(text: 'Sign In'),
                  Tab(text: 'Sign Up'),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: const [
                  SignInPage(),
                  SignUpPage(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();

  void _login() async {
    final user = await MongoService.login(_phoneController.text, _passwordController.text);
    if (user != null && mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => DashboardScreen(user: user)),
      );
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Invalid Credentials')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text("Welcome Back", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text("Enter your details to continue", style: TextStyle(color: Colors.grey.shade600)),
          const SizedBox(height: 32),
          TextField(controller: _phoneController, decoration: const InputDecoration(labelText: 'Phone Number', prefixIcon: Icon(Icons.phone_outlined))),
          const SizedBox(height: 16),
          TextField(controller: _passwordController, decoration: const InputDecoration(labelText: 'Password', prefixIcon: Icon(Icons.lock_outline)), obscureText: true),
          const SizedBox(height: 32),
          ElevatedButton(onPressed: _login, child: const Text('Sign In')),
        ],
      ),
    );
  }
}

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _carNameController = TextEditingController();
  final _carColorController = TextEditingController();
  
  String _taxiModel = 'Sedan';
  String _type = 'user';
  double? _lat;
  double? _lng;
  bool _loadingLocation = false;

  Future<void> _getLocation() async {
    setState(() => _loadingLocation = true);
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    
    if (permission == LocationPermission.whileInUse || permission == LocationPermission.always) {
      Position position = await Geolocator.getCurrentPosition();
      setState(() {
        _lat = position.latitude;
        _lng = position.longitude;
        _loadingLocation = false;
      });
    } else {
      setState(() => _loadingLocation = false);
    }
  }

  void _register() async {
    if (_lat == null || _lng == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please get location first')));
      return;
    }

    final newUser = UserModel(
      name: _nameController.text,
      phone: _phoneController.text,
      password: _passwordController.text,
      type: _type,
      lat: _lat!,
      lng: _lng!,
      taxiModel: _type == 'driver' ? _taxiModel : null,
      carNameModel: _type == 'driver' ? _carNameController.text : null,
      carColor: _type == 'driver' ? _carColorController.text : null,
    );

    await MongoService.insertUser(newUser);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Account Created! Please Sign In.')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(controller: _nameController, decoration: const InputDecoration(labelText: 'Full Name', prefixIcon: Icon(Icons.person_outline))),
          const SizedBox(height: 16),
          TextField(controller: _phoneController, decoration: const InputDecoration(labelText: 'Phone Number', prefixIcon: Icon(Icons.phone_outlined))),
          const SizedBox(height: 16),
          TextField(controller: _passwordController, decoration: const InputDecoration(labelText: 'Password', prefixIcon: Icon(Icons.lock_outline)), obscureText: true),
          const SizedBox(height: 24),
          Row(
            children: [
              const Text('I am a: '),
              Radio(value: 'user', groupValue: _type, onChanged: (v) => setState(() => _type = v.toString())),
              const Text('User'),
              Radio(value: 'driver', groupValue: _type, onChanged: (v) => setState(() => _type = v.toString())),
              const Text('Driver'),
            ],
          ),
          const SizedBox(height: 16),
          if (_type == 'driver') ...[
            DropdownButtonFormField<String>(
              value: _taxiModel,
              decoration: const InputDecoration(labelText: 'Taxi Model'),
              items: ['Sedan', 'Hatchback', 'MPV', 'SUV']
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (v) => setState(() => _taxiModel = v!),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _carNameController,
              decoration: const InputDecoration(labelText: 'Car Name & Model'),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _carColorController,
              decoration: const InputDecoration(labelText: 'Car Colour'),
            ),
          ],
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: _loadingLocation ? null : _getLocation,
            icon: const Icon(Icons.location_on),
            label: Text(_lat == null ? 'Get Location' : 'Location Acquired'),
            style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
          ),
          const SizedBox(height: 32),
          ElevatedButton(onPressed: _register, child: const Text('Sign Up')),
        ],
      ),
    );
  }
}

class DashboardScreen extends StatefulWidget {
  final UserModel user;
  const DashboardScreen({super.key, required this.user});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('UCAB ${widget.user.type == 'user' ? 'Rider' : 'Driver'}'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => ProfileScreen(user: widget.user))),
          ),
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => HistoryScreen(user: widget.user))),
          ),
        ],
      ),
      body: widget.user.type == 'user' 
          ? UserDashboard(user: widget.user) 
          : DriverDashboard(user: widget.user),
    );
  }
}

class UserDashboard extends StatefulWidget {
  final UserModel user;
  const UserDashboard({super.key, required this.user});

  @override
  State<UserDashboard> createState() => _UserDashboardState();
}

class _UserDashboardState extends State<UserDashboard> {
  String _selectedModel = 'Sedan';
  int _duration = 1;
  DateTime _startDateTime = DateTime.now();

  void _bookTaxi() async {
    final driver = await MongoService.findAvailableDriver(_selectedModel);
    if (driver == null) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('No available drivers found for this model.')));
      return;
    }

    final rng = Random();
    final startOtp = (1000 + rng.nextInt(9000)).toString();
    final endOtp = (1000 + rng.nextInt(9000)).toString();

    final booking = BookingModel(
      userId: widget.user.id!,
      driverId: driver.id!,
      taxiModel: _selectedModel,
      startTime: _startDateTime,
      endTime: _startDateTime.add(Duration(hours: _duration)),
      durationHours: _duration,
      startOtp: startOtp,
      endOtp: endOtp,
    );

    await MongoService.createBooking(booking);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Booking Created! Check History.')));
      Navigator.push(context, MaterialPageRoute(builder: (context) => HistoryScreen(user: widget.user)));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Where to?', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text('Book your preferred ride instantly.', style: TextStyle(color: Colors.grey.shade600)),
          const SizedBox(height: 32),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  DropdownButtonFormField<String>(
                    value: _selectedModel,
                    decoration: const InputDecoration(labelText: 'Select Vehicle Type', prefixIcon: Icon(Icons.directions_car)),
                    items: ['Sedan', 'Hatchback', 'MPV', 'SUV'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                    onChanged: (v) => setState(() => _selectedModel = v!),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    decoration: const InputDecoration(labelText: 'Duration (Hours)', prefixIcon: Icon(Icons.timer)),
                    keyboardType: TextInputType.number,
                    onChanged: (v) => _duration = int.tryParse(v) ?? 1,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: ListTile(
            title: Text("Start Time: ${_startDateTime.toString().split('.')[0]}"),
            trailing: const Icon(Icons.calendar_today),
            onTap: () async {
              final d = await showDatePicker(context: context, firstDate: DateTime.now(), lastDate: DateTime.now().add(const Duration(days: 7)), initialDate: _startDateTime);
              if (d != null) {
                final t = await showTimePicker(context: context, initialTime: TimeOfDay.fromDateTime(_startDateTime));
                if (t != null) {
                  setState(() => _startDateTime = DateTime(d.year, d.month, d.day, t.hour, t.minute));
                }
              }
            },
          ),
          ),
          const Spacer(),
          ElevatedButton(onPressed: _bookTaxi, child: const Text('Book Now')),
        ],
      ),
    );
  }
}

class DriverDashboard extends StatefulWidget {
  final UserModel user;
  const DriverDashboard({super.key, required this.user});

  @override
  State<DriverDashboard> createState() => _DriverDashboardState();
}

class _DriverDashboardState extends State<DriverDashboard> {
  void _toggleAvailability(bool val) async {
    setState(() => widget.user.isAvailable = val);
    await MongoService.updateUser(widget.user);
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(30),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: widget.user.isAvailable ? Colors.green.shade50 : Colors.red.shade50,
            ),
            child: Icon(
              widget.user.isAvailable ? Icons.wifi : Icons.wifi_off,
              size: 64,
              color: widget.user.isAvailable ? Colors.green : Colors.red,
            ),
          ),
          const SizedBox(height: 24),
          Text(widget.user.isAvailable ? "You are Online" : "You are Offline", style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Switch(value: widget.user.isAvailable, onChanged: _toggleAvailability),
          const SizedBox(height: 40),
          ElevatedButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => HistoryScreen(user: widget.user))),
            style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16)),
            child: const Text('View Bookings'),
          ),
        ],
      ),
    );
  }
}

class HistoryScreen extends StatefulWidget {
  final UserModel user;
  const HistoryScreen({super.key, required this.user});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  List<BookingModel> _bookings = [];

  @override
  void initState() {
    super.initState();
    _loadBookings();
  }

  void _loadBookings() async {
    List<BookingModel> res;
    if (widget.user.type == 'user') {
      res = await MongoService.getBookingsForUser(widget.user.id!);
    } else {
      res = await MongoService.getBookingsForDriver(widget.user.id!);
    }
    setState(() => _bookings = res.reversed.toList());
  }

  void _verifyOtp(BookingModel booking, String type) async {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Enter $type OTP'),
        content: TextField(controller: controller, keyboardType: TextInputType.number),
        actions: [
          TextButton(
            onPressed: () async {
              if (controller.text == (type == 'Start' ? booking.startOtp : booking.endOtp)) {
                booking.status = type == 'Start' ? 'active' : 'completed';
                await MongoService.updateBooking(booking);
                Navigator.pop(context);
                _loadBookings();
                if (booking.status == 'completed') {
                  _showRatingDialog(booking);
                }
              } else {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Invalid OTP')));
              }
            },
            child: const Text('Verify'),
          )
        ],
      ),
    );
  }

  void _showRatingDialog(BookingModel booking) {
    final reviewController = TextEditingController();
    double rating = 5.0;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Rate Ride'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Rating (1-5)'),
            Slider(value: rating, min: 1, max: 5, divisions: 4, label: rating.toString(), onChanged: (v) => rating = v),
            TextField(controller: reviewController, decoration: const InputDecoration(labelText: 'Review')),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () async {
              if (widget.user.type == 'user') {
                booking.driverRating = rating;
                booking.driverReview = reviewController.text;
              } else {
                booking.userRating = rating;
                booking.userReview = reviewController.text;
              }
              await MongoService.updateBooking(booking);
              Navigator.pop(context);
              _loadBookings();
            },
            child: const Text('Submit'),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('History')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: _bookings.length,
        separatorBuilder: (ctx, i) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final b = _bookings[index];
          Color statusColor = Colors.grey;
          if (b.status == 'active') statusColor = Colors.blue;
          if (b.status == 'completed') statusColor = Colors.green;

          return Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(b.taxiModel, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(color: statusColor.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
                        child: Text(b.status.toUpperCase(), style: TextStyle(color: statusColor, fontWeight: FontWeight.bold, fontSize: 12)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text('Time: ${b.startTime.toString().split('.')[0]}', style: TextStyle(color: Colors.grey.shade700)),
                  const SizedBox(height: 8),
                  if (widget.user.type == 'user') Text('Start OTP: ${b.startOtp}  •  End OTP: ${b.endOtp}', style: const TextStyle(fontWeight: FontWeight.w600)),
                  if (b.status == 'active' || b.status == 'assigned') ...[
                    FutureBuilder<UserModel?>(
                      future: MongoService.getUserById(widget.user.type == 'user' ? b.driverId : b.userId),
                      builder: (context, snapshot) {
                        if (!snapshot.hasData) return const SizedBox();
                        return SelectableText('Location: ${snapshot.data!.googleMapLink}');
                      },
                    ),
                  ],
                  if (widget.user.type == 'driver' && b.status != 'completed') ...[
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: () => _verifyOtp(b, b.status == 'pending' ? 'Start' : 'End'),
                        child: Text(b.status == 'pending' ? 'Start Ride' : 'End Ride'),
                      ),
                    ),
                  ]
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class ProfileScreen extends StatefulWidget {
  final UserModel user;
  const ProfileScreen({super.key, required this.user});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late TextEditingController _nameController;
  late TextEditingController _phoneController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.user.name);
    _phoneController = TextEditingController(text: widget.user.phone);
  }

  void _update() async {
    widget.user.name = _nameController.text;
    widget.user.phone = _phoneController.text;
    await MongoService.updateUser(widget.user);
    if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Profile Updated')));
  }

  void _delete() async {
    await MongoService.deleteUser(widget.user.id!);
    if (mounted) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const AuthScreen()),
        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Center(child: CircleAvatar(radius: 50, backgroundColor: Color(0xFFE2E8F0), child: Icon(Icons.person, size: 50, color: Colors.grey))),
            const SizedBox(height: 32),
            TextField(controller: _nameController, decoration: const InputDecoration(labelText: 'Full Name', prefixIcon: Icon(Icons.person_outline))),
            const SizedBox(height: 16),
            TextField(controller: _phoneController, decoration: const InputDecoration(labelText: 'Phone Number', prefixIcon: Icon(Icons.phone_outlined))),
            const SizedBox(height: 24),
            const Text('Location Link:', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(8)),
              child: SelectableText(widget.user.googleMapLink, style: TextStyle(color: Colors.blue.shade700)),
            ),
            const Spacer(),
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ElevatedButton(onPressed: _update, child: const Text('Update Info')),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: _delete,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white),
                  child: const Text('Delete Account'),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
