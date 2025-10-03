import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFF4ECDC4),
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Text(
                '+n',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(width: 8),
            const Text(
              'MEDIXY',
              style: TextStyle(
                color: Colors.black,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.menu, color: Colors.grey),
            onPressed: () {
              showModalBottomSheet(
                context: context,
                backgroundColor: Colors.transparent,
                isScrollControlled: true,
                builder: (context) => const CustomDrawer(),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.notifications_outlined, color: Color(0xFF4ECDC4)),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const GreetingSection(),
            const SizedBox(height: 20),
            const ConsultationCards(),
            const SizedBox(height: 20),
            const SearchDoctorField(),
            const SizedBox(height: 20),
            const DoctorsNearYouSection(),
            const SizedBox(height: 20),
            const SpecializationSection(),
            const SizedBox(height: 20),
            const PromotionalBanner(),
            const SizedBox(height: 20),
            const SpecialFeaturesSection(),
          ],
        ),
      ),
    );
  }
}

class GreetingSection extends StatelessWidget {
  const GreetingSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Hello!',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        Row(
          children: [
            const Text(
              'ELON MUSK',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF4ECDC4),
              ),
            ),
            const Spacer(),
            Row(
              children: [
                const Icon(Icons.location_on, color: Color(0xFF4ECDC4), size: 16),
                const SizedBox(width: 4),
                const Text(
                  'New Delhi',
                  style: TextStyle(color: Colors.grey, fontSize: 14),
                ),
                const Icon(Icons.keyboard_arrow_down, color: Colors.grey, size: 16),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

class ConsultationCards extends StatelessWidget {
  const ConsultationCards({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: ConsultationCard(
            title: 'Online Consultation',
            image: 'assets/images/intro_1.png',
            //color: const Color(0xFFE8F8F7),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: ConsultationCard(
            title: 'Clinic Consultation',
            image: 'assets/images/intro_2.png',
            //color: const Color(0xFFFFF0F5),
          ),
        ),
      ],
    );
  }
}

class ConsultationCard extends StatelessWidget {
  final String title;
  final String image;
  final Color? color;

  const ConsultationCard({
    super.key,
    required this.title,
    required this.image,
     this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Column(
        children: [
          Container(
            height: 80,
            width: 80,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              image: DecorationImage(
                image: AssetImage(image),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}

class SearchDoctorField extends StatelessWidget {
  const SearchDoctorField({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        //color: Colors.grey[100],
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: const TextField(
        decoration: InputDecoration(
          hintText: 'Search Your Doctor',
          hintStyle: TextStyle(color: Colors.grey),
          prefixIcon: Icon(Icons.search, color: Color(0xFF4ECDC4)),
          border: InputBorder.none,
        ),
      ),
    );
  }
}

class DoctorsNearYouSection extends StatelessWidget {
  const DoctorsNearYouSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Doctors near you',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 120,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: const [
              DoctorCard(
                name: 'Dr. Akshay Rana',
                specialty: 'General Physician',
                experience: '5 Years Experience',
              ),
              DoctorCard(
                name: 'Dr. Umar Ahmad',
                specialty: 'Dental Surgeon',
                experience: '6 Years Experience',
              ),
              DoctorCard(
                name: 'Dr. Sanjay Singh',
                specialty: 'Orthopedic Surgeon',
                experience: '5 Years Experience',
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class DoctorCard extends StatelessWidget {
  final String name;
  final String specialty;
  final String experience;

  const DoctorCard({
    super.key,
    required this.name,
    required this.specialty,
    required this.experience,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Column(
        children: [
          const CircleAvatar(
            radius: 25,
            backgroundColor: Colors.grey,
            child: Icon(Icons.person, color: Colors.white),
          ),
          const SizedBox(height: 8),
          Text(
            name,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          Text(
            specialty,
            style: const TextStyle(
              fontSize: 10,
              color: Colors.grey,
            ),
            textAlign: TextAlign.center,
          ),
          // Text(
          //   experience,
          //   style: const TextStyle(
          //     fontSize: 10,
          //     color: Colors.grey,
          //   ),
          //   textAlign: TextAlign.center,
          // ),
        ],
      ),
    );
  }
}

class SpecializationSection extends StatelessWidget {
  const SpecializationSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Specialization',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 12),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 4,
          crossAxisSpacing: 16,
          mainAxisSpacing: 25,
          children: const [
            SpecializationCard(
              icon: Icons.medical_services,
              title: 'General Physician',
              bgColor: Color(0xFFE8F8F7),
            ),
            SpecializationCard(
              icon: Icons.healing,
              title: 'Dental Health',
              bgColor: Color(0xFFFFF8E1),
            ),
            SpecializationCard(
              icon: Icons.local_hospital,
              title: 'Homeopathy',
              bgColor: Color(0xFFE8F5E8),
            ),
            SpecializationCard(
              icon: Icons.child_care,
              title: 'Child Specialist',
              bgColor: Color(0xFFFFF0F5),
            ),
            SpecializationCard(
              icon: Icons.hearing,
              title: 'Ear, Nose & Throat',
              bgColor: Color(0xFFFFF0F5),
            ),
            SpecializationCard(
              icon: Icons.face,
              title: 'Skin & Hair',
              bgColor: Color(0xFFE8F8F7),
            ),
            SpecializationCard(
              icon: Icons.female,
              title: 'Women\'s Health',
              bgColor: Color(0xFFFFF0F5),
            ),
            SpecializationCard(
              icon: Icons.add,
              title: '& more',
              bgColor: Color(0xFFE8F8F7),
            ),
          ],
        ),
      ],
    );
  }
}

class SpecializationCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color bgColor;

  const SpecializationCard({
    super.key,
    required this.icon,
    required this.title,
    required this.bgColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,           // <-- use min, not max

      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          height: 60,
          width: 60,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: Icon(
            icon,
            size: 28,
            color: const Color(0xFF4ECDC4),
          ),
        ),
        const SizedBox(height: 6),
        Flexible(                               // <-- allow multi-line text
          child: Text(
            title,
            textAlign: TextAlign.center,
            maxLines: 2,                       // optional safety limit
            overflow: TextOverflow.visible,    // keep 2 lines visible
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}

class PromotionalBanner extends StatelessWidget {
  const PromotionalBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 5,horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.orange.withOpacity(0.3),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.local_fire_department,
            color: Colors.orange,
            size: 24,
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Text(
              'Get Flat 70% OFF on your first 3 Consultations',
              style: TextStyle(
                color: Colors.orange,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}


class SpecialFeaturesSection extends StatelessWidget {
  const SpecialFeaturesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Special Features',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
        height: 250, // Adjust height based on your card content
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: const [
              SpecialFeatureCard(
                title: 'Second Opinion',
                subtitle1:
                'Experts review your diagnosis - ',
                subtitle2: 'for safer and smarter care',
                image: 'assets/images/intro_1.png',
                bgColor: Color(0xFFE0F7FA),
              ),
              SpecialFeatureCard(
                title: 'Dietitian',
                subtitle1: 'Nutrition guidance for a ',
                subtitle2: 'Healthier you',
                image: 'assets/images/otp1.png',
                bgColor: Color(0xFFE8F5E9),
              ),
              SpecialFeatureCard(
                title: 'Mental Health',
                subtitle1: 'Consultation for ',
                subtitle2: 'Psychological Counseling',
                image: 'assets/images/intro_1.png',
                bgColor: Color(0xFFFFF3E0),
              ),
              SpecialFeatureCard(
                title: 'Physiotherapist',
                subtitle1: 'Specialized Care for ',
                subtitle2: 'Pain Management',
                image: 'assets/images/otp1.png',
                bgColor: Color(0xFFF3E5F5),
              ),
              SpecialFeatureCard(
                title: 'Nursing Facility',
                subtitle1: 'Professional nursing care, ',
                subtitle2: 'at your home',
                image: 'assets/images/intro_1.png',
                bgColor: Color(0xFFF3E5F5),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class SpecialFeatureCard extends StatelessWidget {
  final String title;
  final String subtitle1;
  final String subtitle2;

  final String image;
  final Color bgColor;

  const SpecialFeatureCard({
    super.key,
    required this.title,
    required this.subtitle1,
    required this.subtitle2,
    required this.image,
    required this.bgColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 190, // Card width
      margin: const EdgeInsets.only(right: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Color(0xFF49BFAB),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Medixcy",
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Align(
                alignment: Alignment.topRight,
                child: Image.asset(
                  'assets/images/med_icon.png', // optional small logo
                  height: 20,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 10),

          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: subtitle1,
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 15,
                  ),
                ),
                TextSpan(
                  text: subtitle2,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),
          Align(
            alignment: Alignment.bottomCenter,
            child: Image.asset(
              image,
              height: 90,
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),
    );
  }
}


class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.9,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Column(
        children: [
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.only(top: 8, bottom: 16),
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(20),
            color: const Color(0xFFE8F8F7),
            child: Column(
              children: [
                const SizedBox(height: 40),
                Row(
                  children: [
                    const CircleAvatar(
                      radius: 30,
                      backgroundColor: Colors.grey,
                      child: Icon(Icons.person, color: Colors.white, size: 30),
                    ),
                    const SizedBox(width: 16),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Elon Musk',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'Medixy Id: 2024012',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Row(
                      children: [
                        const Icon(Icons.location_on, color: Color(0xFF4ECDC4), size: 16),
                        const SizedBox(width: 4),
                        const Text(
                          'Delhi',
                          style: TextStyle(color: Colors.grey, fontSize: 12),
                        ),
                        const Icon(Icons.keyboard_arrow_down, color: Colors.grey, size: 16),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                DrawerItem(
                  icon: Icons.calendar_today,
                  title: 'My Appointments',
                  onTap: () {},
                ),
                DrawerItem(
                  icon: Icons.shopping_bag,
                  title: 'Orders',
                  onTap: () {},
                ),
                DrawerItem(
                  icon: Icons.people,
                  title: 'My Doctors',
                  onTap: () {},
                ),
                DrawerItem(
                  icon: Icons.medical_services,
                  title: 'Medical Records',
                  onTap: () {},
                ),
                DrawerItem(
                  icon: Icons.payment,
                  title: 'Payment History',
                  onTap: () {},
                ),
                DrawerItem(
                  icon: Icons.security,
                  title: 'Insurance Policy',
                  onTap: () {},
                ),
                DrawerItem(
                  icon: Icons.article,
                  title: 'HealthLine Articles',
                  onTap: () {},
                ),
                DrawerItem(
                  icon: Icons.location_city,
                  title: 'Our Centers',
                  onTap: () {},
                ),
                DrawerItem(
                  icon: Icons.feedback,
                  title: 'Suggestion & Feedback',
                  onTap: () {},
                ),
                DrawerItem(
                  icon: Icons.person_add,
                  title: 'Invite Friends',
                  onTap: () {},
                ),
                DrawerItem(
                  icon: Icons.help,
                  title: 'Help Center',
                  onTap: () {},
                ),
                DrawerItem(
                  icon: Icons.local_hospital,
                  title: 'Are you a doctor ?',
                  onTap: () {},
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const Text(
                  'Join us at',
                  style: TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.camera_alt),
                      onPressed: () {},
                    ),
                    IconButton(
                      icon: const Icon(Icons.play_arrow),
                      onPressed: () {},
                    ),
                    IconButton(
                      icon: const Icon(Icons.facebook),
                      onPressed: () {},
                    ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () {},
                    ),
                  ],
                ),
                const Text(
                  'HealthLine',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF4ECDC4),
                  ),
                ),
                const Text(
                  'Made in India',
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class DrawerItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const DrawerItem({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: Colors.black87),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          color: Colors.black87,
        ),
      ),
      onTap: onTap,
    );
  }
}