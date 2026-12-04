# University portal chalane ki A-to-Z guide

Is guide ko us din se parhein jab university ka portal tayyar hai aur pehli class chalani hai. Hum misaal ke liye maan rahe hain ke abhi koi student, teacher, term ya course darj nahin hua. Agar aapke portal mein koi record pehle se hai to usay khol kar milayein aur usi se agla qadam karein. Maujooda data ko saaf karne ki zaroorat nahin hai.

Puri guide mein ek hi misaal chalegi. **Sara** BS Information Technology ki nayi student hai. Uska section **IT-A** hai. **Ali** uska teacher hai. Pehli term **Fall 2026** hai aur uske baad **Spring 2027**. Yeh samjhane ke liye naam, tareekhein aur raqam hain. Screen aur button ke naam English mein wahi rakhe gaye hain jo naye sidebar mein milenge. **Academic → Degree Programs** ka matlab hai ke pehle sidebar mein **Academic** dropdown kholein, phir **Degree Programs** chunein. Admin sidebar upar se neeche kaam ki tarteeb se bana hai: **Admissions → Students → Teachers → Academic → Classes → Exams & Results → Fees & Payments → Reports & Logs → Users & Security**.

## Ek nazar mein poora safar

| Marhala | Pehle kya hoga | Iske baad kya mumkin hoga |
| --- | --- | --- |
| [1–5. University ki bunyaad](#university-ki-bunyaad) | Admin login, department, program, section, academic year, term, courses aur teachers | Semester ka parhai ka plan ban sakega |
| [6–9. Semester ki tayyari](#semester-ki-tayyari) | Plan approve hoga, har class ko teacher milega, marks ka tareeqa, timetable aur fees tay honge | Students ko asal classes mein enroll kiya ja sakega |
| [10–12. Student ki entry aur fees](#student-ki-entry-aur-fees) | Admission, student login, semester enrollment, course registration aur payment review | Sara ke paas apna course record, timetable aur fee status hoga |
| [13–16. Semester ke dauran](#semester-ke-dauran) | Lectures, attendance, leave, assignments, quizzes, marks aur admit card | Teacher ke paas semester result tayyar karne ka record hoga |
| [17–20. Result aur agla semester](#result-aur-agla-semester) | Course review, semester publication, transcript aur promotion | Sara aglay semester ke courses chun sakegi |
| [Rozmarra madad](#rozmarra-madad) | Notifications, reports, audit, talaash aur aam rukawatein | Aap pata kar sakenge ke kaam kis ke paas ruka hai |

### Academic year, term, semester aur class ka farq

| Lafz | Sara ki misaal se matlab |
| --- | --- |
| **Academic year** | **2026-2027** woh saal hai jiske andar teaching terms aati hain. |
| **Term** | **Fall 2026** asal calendar ki muddat hai. Class, timetable, attendance aur assessment ki tareekhein is term se judi hain. Ek term mein mukhtalif batches apne mukhtalif semesters parh sakte hain. |
| **Semester aur curriculum** | **Semester 1** Sara ki degree ka pehla marhala hai. **Curriculum** BSIT ke us marhalay ki manzoor-shuda course list hai. Agla batch isi plan se kisi aur term mein shuru ho sakta hai. |
| **Course, offering aur enrollment** | **IT101** catalog mein ek subject hai. **Fall 2026 mein IT-A ko Ali ka IT101 parhana** uski offering ya semester class hai. **Sara ka us class mein naam** uski course registration hai. Uski **semester enrollment** batati hai ke woh kis term, semester aur section mein hai. |

### Kaun kya karta hai

| Shakhs | Uska kaam |
| --- | --- |
| **Super Admin / Academic Admin** | Pehla administrator access sambhalta hai. Academic Admin apne ikhtiyarat ke mutabiq setup, admissions, enrollments, fees aur results chalata hai. |
| **HOD / Program Coordinator** | Academic record aur semester sheet dekhta aur ijazat ke mutabiq approve karta hai. Default role mein course submission review aur final publication ke ikhtiyarat Academic Admin ke paas hain. |
| **Finance ka zimmedar staff** | Jis account ko fee review ka ikhtiyar mila hai woh payment ki rasid verify karta hai. Default Academic Admin bhi yeh kaam kar sakta hai. |
| **Teacher** | Apni assigned class ki student list, hazri, teaching material, leaves, assessments aur marks sambhalta hai. |
| **Applicant → Student** | Applicant admission ke liye darkhwast deta hai. Student ka academic profile aur login link honay ke baad woh apne courses, fees, results aur documents kholta hai. |

## University ki bunyaad

### 1. Portal kholein aur pehla administrator tayyar karein

1. Agar portal aapke computer par chalta hai, pehle Laragon mein database service start honi chahiye. Pehle se installed project mein support operator project folder se `composer run dev` chala sakta hai. Is se site aur live notifications ki services shuru hoti hain. Hosted portal par apni university ka diya hua address kholein. [Local server chalane ki tafseel](../../README.md#step-8-start-local-servers)
2. Local setup mein [university home page](http://localhost:8001/) kholein. Agar admin pehle se maujood hai to uski email aur password se [staff aur student login](http://localhost:8001/login) par sign in karein.
3. Sirf bilkul nayi installation mein, jab koi user bana hi nahin, pehla account university ke administrator ka banayein. Naam, email, 11 digit phone aur password ki confirmation dein. Is flow mein pehle user ko **Super Admin** milta hai. [Pehla account banane ki screen](http://localhost:8001/signup)
4. Mazeed office staff ke liye **Users & Security → User Accounts → Add User** se login banayein. **Users & Security → Roles & Permissions** mein us shakhs ko kaam ke mutabiq role de kar save karein. Agar login ke baad *pending role assignment* aaye to admin yahin uska role check kare.
5. **Users & Security → User Accounts** mein email aur login hota hai. **Teachers** aur **Students → All Students** mein us shakhs ka academic profile hota hai. Teacher ya student banate waqt neeche diya hua linked-account flow istemal karein. Ek shakhs ke liye do login banana zaroori nahin.

Login ke baad admin ko dashboard ke saath **Admissions**, **Students**, **Teachers**, **Academic**, **Classes**, **Exams & Results** aur **Fees & Payments** jaise tarteeb-waar menus nazar aate hain. Har shakhs ka sidebar uske role ke mutabiq hota hai.

### 2. Department, program aur section isi tarteeb se banayein

1. **Academic → Departments** mein department banayein, misaal **Information Technology**.
2. **Academic → Degree Programs** mein department chunein. Program ka naam **BS Information Technology**, code **BSIT**, duration **4 saal**, total **8 semesters** aur active status save karein.
3. **Classes → Class Sections** mein **IT-A** banayein aur Information Technology department se jorein. Doosre group ke liye **IT-B** alag section hoga.
4. Aage forms mein isi program aur isi department ka section chunein. Is se Sara ko IT-A ki classes aur teacher milenge. Admin ko sara degree setup har naye student ke liye dobara banana nahin parta.

### 3. Academic year aur teaching term banayein

1. **Academic → Years & Semesters → Academic year** kholein. Misaal mein saal **2026-2027**, shuru **1 August 2026** aur khatam **31 July 2027** rakhein. Saal ka naam lagatar do saalon ka hota hai aur tareekhein unhi saalon se milti hain.
2. Usi screen par **New term** chunein. Isi academic year mein **Fall 2026**, **1 September 2026** se **31 January 2027** tak, darj karein. Nayi classes chalane ke liye **Active** chunein.
3. **Spring 2027** ko **1 February 2027** se **30 June 2027** tak pehle **Planned** rakh sakte hain. Jab uski classes tayyar karni hon tab usay **Active** karein. Dono terms isi academic year mein aa sakti hain.
4. Asal kaam ya practice ke liye apni teaching dates use karein. Hazri aaj ya guzri hui class ki lagti hai. Agar aaj ki tareekh term aur enrollment ki dates se bahar hai to sirf term ko *Active* karne se hazri darj nahin hogi.

Enrollment form ki term list mein active term aati hai. Classes ban jaane ke baad us term ka naam, year aur tareekhein lock ho jaati hain, is liye unhein pehle mila lein.

### 4. Subjects ka catalog banayein

1. **Academic → Subjects & Courses** mein har subject ka unique code, naam, description, credit hours, total marks aur **Active** status dein. Credit hours ka istemal fee aur GPA ki calculation mein hota hai.
2. Misaal mein **IT101 – Introduction to Computing** aur **MTH101 – Mathematics** banayein. Dono **3 credit hours** ke hain. Is tarah Sara ka pehla load **6 credits** hoga.
3. Catalog mein har course ke attendance, midterm aur final marks ka jor total ke barabar rakhein. Misaal **10 + 30 + 60 = 100**. Baad mein isi class ki detailed assessment scheme mein assignment aur quiz ka hissa bhi tay hoga.
4. Agle semester ke liye naye subjects catalog mein add karein. Kisi purane subject ko repeat karane ke liye uska doosra code banane se uski pehli aur doosri koshish ka rishta toot sakta hai. Wahi course istemal karein.

### 5. Teacher ka profile aur login jorein

1. **Teachers → Add Teacher** kholein. Ali ka naam, email, 11 digit phone aur zaroorat ho to specialization aur photo dein.
2. Naye teacher ke liye **Create Teacher Panel account** tick karein. Kam az kam 8 characters ka panel password dein, confirm karein aur **Add Teacher** dabayein. Is se profile aur Teacher role wala login saath ban jaate hain.
3. Agar Ali ka account **Users & Security → User Accounts** mein pehle se hai, **Users & Security → Roles & Permissions** mein uska Teacher role dekhein. Teacher form ke **Login Account** mein uska available account select karein. Agar pehle sirf profile banaya tha, **Teachers → Edit** mein munasib login link karein.
4. Ali apni email aur password se sign in kare. **Teacher Panel** khulna login ki tasdeeq hai. **My Classes & Students** mein class qadam 7 ke baad nazar aayegi.

## Semester ki tayyari

### 6. Program ka semester plan banayein aur approve karein

1. **Academic → Semester Study Plans → Add semester plan** kholein. **BSIT**, **Semester 1** aur version ka naam, jaise **BSIT-2026-v1**, dein.
2. IT101 aur MTH101 select karein. Is misaal mein dono **Required** hain. Jis subject mein choice deni ho usay **Elective** mark karein.
3. **Save draft** dabayein. Dobara code, subjects aur credits dekhein. Phir **Approve saved curriculum** karein. Agar aakhri waqt kuch badla hai to pehle draft save karein.
4. Har semester ki apni manzoor-shuda list chahiye. Semester 1 shuru karne ke liye uska plan kaafi hai. Semester 2 ki classes banane se pehle Semester 2 ka plan bhi isi tarah approve karein. Approved version lock ho jata hai. Mustaqbil ki tabdeeli ke liye naya version banayein.

### 7. Plan se asal classes banayein aur teacher assign karein

1. **Classes → Assign Teachers & Classes** mein **Fall 2026 → BSIT → Information Technology / IT-A → Semester 1 ka approved plan** chunein.
2. Har nayi course row mein teacher chunein. Is misaal mein dono rows mein Ali chunein. Asal semester mein har subject ke saamne uska apna teacher chunein. **Prepare semester classes** dabayein.
3. **Classes → Active Class Offerings** mein term filter laga kar code, section aur teacher dekhein. Yahan **Active** class khulne ka status hai. **Assessment scheme** ka status alag batata hai ke marks ki taqseem approve hui hai.
4. Ali apne **Teacher Panel → My Classes & Students** mein IT101 khol kar term aur section check kare. Yahan filhal **0 students** hona durust hai. Qadam 11 ki semester enrollment ke baad Sara nazar aayegi. Har doosre section ke liye isi term mein us section ki classes tayyar karein.

### 8. Har class ka marks plan aur weekly timetable tay karein

1. **Classes → Active Class Offerings** mein IT101 ki row par **Approve scheme** kholein. Misaal ke taur par **attendance 10, assignment 10, quiz 5, midterm 25, final 50** rakhein. Jor **100** hai. Attendance ka hissa course mein pehle se tay hai. **Approve & lock scheme** se pehle har value mila lein. List mein **Approved - Locked** dekh kar tasdeeq karein. MTH101 ki row ke liye bhi alag scheme approve karein.
2. **Classes → Class Timetable → Add Room** mein room ka naam, code, type aur capacity dein. Phir **Add Time Slot** mein Fall 2026, din, shuru aur khatam honay ka waqt aur slot ki type dein.
3. **Schedule Class** mein IT101 ki IT-A offering, uska assigned teacher Ali, active room aur isi term ka teaching slot chunein. Misaal **Monday, 9 se 10 baje, Room 101**. Ek hi slot mein teacher, room ya section pehle se masroof ho to doosra slot ya room chunein. Break ke slot mein class schedule nahin hoti.
4. **Teacher Panel → My Timetable** mein Ali ko apni class nazar aani chahiye. Sara registration ke baad **My Timetable** mein apna schedule dekhegi. Timetable har hafte ki planning hai. Har asal class ki hazri qadam 13 mein lagti hai.

### 9. Enrollment se pehle fee structure save karein

1. **Fees & Payments → Fee Structures** mein BSIT chunein. **Effective term** mein Fall 2026 chunein, ya **All future terms** rakhein agar yahi aam rate hai. Isi program aur term ka active rate maujood ho to woh aam rate par pehli tarjeeh leta hai.
2. Structure ka naam, due days aur raqam bharein. Pehli invoice ke liye admission, registration, refundable security aur processing charges hain. Har semester ke liye enrollment fee, **tuition per credit hour** aur exam fee hain. Configured final semester par convocation charge bhi lag sakta hai.
3. **Active for new invoices** tick kar ke **Save fee structure** karein. Student ke liye invoice banne se pehle yeh check karna asaan hai ke kis term aur kis program ka rate lagega.
4. Misaal mein 6 credits × PKR 3,000 = PKR 18,000 tuition. Enrollment PKR 1,000 aur exam PKR 2,000 mila kar **PKR 21,000**. Agar pehli invoice par admission fee PKR 3,000 bhi lage aur baqi one-time charges zero hon to total **PKR 24,000**. Agar Sara ki active tuition scholarship 25% hai to tuition se PKR 4,500 ghat kar pehli invoice **PKR 19,500** hogi.

## Student ki entry aur fees

### 10. Applicant ko student banayein

**Online admission ka rasta**

1. Sara public website par **Admissions → New Applicant Register** se applicant account banaye. Wapas aane par **Sign In to Apply** mein wohi email aur password use kare. Agar koi sirf maloomat mangna chahta hai to public inquiry bhej sakta hai. Admin **Admissions → Website Inquiries** mein uska follow-up status darj karta hai. Inquiry bhejna application ki shart nahin hai. [Admissions Portal](http://localhost:8001/admissions/portal)
2. Sara application mein personal aur pichli taleem ki maloomat, department, program aur admission type bhare. **Regular** pehli dafa BSIT shuru karne ke liye hai. Scholarship claim ya supporting document ho to form mein shamil kare. Submit ke baad **application number** sambhale aur applicant dashboard mein status dekhe.
3. Admin **Admissions → Online Applications** mein application number ya naam se record khole, details aur documents dekhe, phir **Under Academic Review**, **Approved for Admission** ya zaroorat par **Rejected / Ineligible** ka faisla save kare.
4. Manzoor-shuda applicant ko student banane ke liye enrollment action kholein. Sahi section **IT-A**, manzoor scholarship percentage aur portal account ka option check karein. Isi applicant ka maujooda login student profile ke saath link ho sakta hai.
5. **Students → All Students** mein Sara ka **REG number** dekhein. Application number uski darkhwast ki pehchan tha. REG number aage fees, attendance aur results mein use hoga. **Admissions** mein *Enrolled* ka matlab student record ban gaya hai. Uski Fall classes mein jagah qadam 11 par banti hai.

**Agar admission pehle hi office se ho chuka hai,** admin seedha **Students → All Students → Add Student** mein details, program, department aur section bhar sakta hai. Naya portal login banaye ya sahi Student role wala available account link kare. Phir seedha qadam 11 karein. Online application se ban chuki Sara ko dobara add karne ki zaroorat nahin.

**ADP ya migration ke zariye aane wale student ke online form** mein pichla institution aur degree dein, transferred credits aur documents check karein. Online conversion ka yeh rasta **Semester 5** ki placement banata hai. Us student ke liye qadam 11 mein Semester 5 ka approved plan aur usi section ki classes chahiye. Agar regular batch bhi isi section aur term mein Semester 5 par hai to dono ek hi class aur teacher ke saath parh sakte hain. Pichle idare ke tasdeeq-shuda credits degree ke earned credits mein alag dikhte hain. University ka apna CGPA yahan parhe gaye courses se banta hai.

### 11. Pehli semester enrollment banayein aur dono panels par milayein

1. **Students → Semester Enrollments → New Enrollment** kholein. Sara ko REG number se pehchanein, active **Fall 2026** chunein aur **BSIT Semester 1** ka approved curriculum lagayein.
2. Preview mein teacher ke saath dono required courses aur **6 credit hours** dekhein. Pehli enrollment mein required classes shamil hoti hain. Elective bhi lena ho to available list mein usay select karein. Kisi required subject ke saamne missing class ho to qadam 7 mein usi section aur term ki offering poori karein.
3. **Create Enrollment** karein. List mein Sara ki Semester 1 row **Active** aur sahi year ke saath honi chahiye. Ek student ki ek waqt mein ek active semester enrollment hoti hai.
4. Sara apne login par **My Profile & Overview**, **My Enrolled Courses** aur **My Timetable** khole. Ali **Teacher Panel → My Classes & Students → IT101** mein Sara ka naam dekhe. Yehi enrollment dono taraf ki list banati hai.
5. **Student Portal → Register Courses** mein isi active semester ki mazeed available offerings select karke save ki ja sakti hain. Pehle se registered credits aur naye credits mila kar default had **21** hai. Misaal ke 6 credits mein 3-credit elective add ho to fee ab **9 credits** par banegi. Payment proof bhejne se pehle student apni final course list check kare.

### 12. Student fee jama kare aur finance tasdeeq kare

1. Sara **Fee Challan & Payments** khole. Program ki fee structure, semester invoice number, credit hours, due date aur har charge milaye. **Fee challan** payment ka slip hai. Zaroorat par uski PDF download kare.
2. Student available tareeqe se raqam ada kare, phir us invoice par payment method, paid date, amount aur reference number agar maujood ho darj kare. Receipt **PDF, JPG ya PNG**, zyada se zyada **5 MB**, upload kare. Portal par yeh pehle se ki gayi payment ka saboot jama hota hai.
3. **Submitted** ka matlab proof review ki list mein aa gaya hai. Portal agla proof qabool karne se pehle is submission ka faisla mangta hai. Submitted aur approved invoice ki raqam aam course refresh se dobara calculate nahin hoti.
4. Authorized staff **Fees & Payments → Verify Fee Payments** mein proof khole. Student, invoice, date, reference aur asal received amount mila kar **Approve** kare. Ghalat receipt par wajah de kar **Reject** kare. Student ko notification milti hai aur woh corrected proof bhej sakta hai.
5. Partial payment mein sirf tasdeeq-shuda raqam count hoti hai. Baqi raqam ka proof bhi approve hona chahiye. Agle semester ki promotion ke liye **current semester invoice ka status Approved** dekhein. Sirf receipt upload ya ek partial payment approve hone se clearance poori nahin hoti.

Agar partial payment ke baad **Paid** ki raqam zero nazar aaye to payment history mein **Approved payment** wali entries dekhein. Maujooda portal unpaid invoice ko dobara kholne par uska hisab naye sire se banata hai aur upar dikhne wali paid raqam reset ho sakti hai. Finance usi invoice ki approved rasidein mila kar baqi raqam ki tasdeeq kare, taake student ek hi payment dobara na kare.

## Semester ke dauran

### 13. Teacher lecture share kare aur hazri lagaye

1. **Teacher Panel → My Classes & Students** mein Ali Fall 2026 ki IT101 class khole. **Course LMS** us class ki online jagah hai jahan teacher lecture notes, files aur parhai ke links share karta hai. Jo material students ko dikhana hai usay publish kare. Class ko koi khabar deni ho to announcement likhe.
2. Sara **My Enrolled Courses** se IT101 ka course workspace khole. Usay apni registered class ka published material aur announcements milenge. Do sections mein ek hi subject chal raha ho to teacher publish karne se pehle section zaroor dekhe.
3. Class ke din Ali **Teacher Panel → Mark Attendance** mein IT101 khole. Date, session type aur slot chune. Date term ke andar, aaj ya is se pehle aur Sara ki enrollment ke din ya uske baad ki honi chahiye. Ek hi date, type aur slot ki hazri pehle ban chuki ho to wohi session khole.
4. Har student ke saamne **Present**, **Absent**, **Late** ya **Excused** lagaye aur **Save complete attendance** kare. Draft abhi adhoori hazri hai. Percentage aur attendance marks mein completed sessions count hote hain.
5. Sara **My Attendance** mein course khol kar apni hazri dekhe. Default policy mein present ka poora, late ka aadha aur absent ka zero credit hai. Excused session ginati se alag hota hai. Misaal mein ek present aur ek late session ho to hazri **1.5 ÷ 2 = 75%** hai.

### 14. Zaroorat ho to leave ki darkhwast dein

1. Sara **Student Portal → Apply for Leave** mein registered course **IT101**, term ke andar start/end dates aur wajah dale. Zaroorat par attachment lagaye aur request bheje. Isi course ki unhi dates ki pending ya approved request pehle se ho to existing request dekhe.
2. Notification IT101 ke assigned teacher ko jati hai. Ali **Teacher Panel → Student Leave Requests** mein dates aur wajah dekh kar approve kare ya wajah likh kar reject kare.
3. Sara ko faislay ki notification milegi aur uski request ka status badlega. Pending request Sara cancel kar sakti hai. Agar us din MTH101 se bhi chhutti chahiye to us class ke liye alag application de.
4. Leave approve karne se darkhwast ka faisla record hota hai. Us din ki asal attendance entry teacher qadam 13 wali screen par lagata hai. Dono records dekh kar hi us din ka haal samjhein.

### 15. Assignment, quiz aur marks ka poora chakkar chalayein

1. **Teacher Panel → Exams, Quizzes & Marks** mein Ali IT101 khole. Approved scheme ka component, jaise **Assignment**, select kare. Title, assessment date, paper ke maximum marks aur course mein uska **weight** dale. Agar paper 20 marks ka hai aur course mein uska hissa 10 hai, to Sara ke 16/20 ka contribution **8/10** hoga.
2. Agar online jawab lena hai to student submission ka option on kare, term ke andar deadline ka din **aur waqt** set kare aur question/instruction file attach kare. Agar midterm class mein kagaz par liya hai to teacher us assessment ke marks enter kar sakta hai. Har assessment ko file upload wala banana zaroori nahin.
3. **Student Portal → Assignments & Marks** mein Sara sawal khole, file download kare aur deadline se pehle jawab likhe, answer file upload kare ya dono kare. Submission ki tareekh aur status check kare. Deadline guzarne ke baad portal submission rokta hai. Deadline se pehle dobara jama karne par latest submission teacher ko milti hai.
4. **Teacher Panel → Exams, Quizzes & Marks** mein Ali student submission khole, jawab dekhe aur sahi student ki row mein marks save kare. Puri enrolled list ke marks bharne ke baad us assessment ke marks **release** kare. Sara apne panel mein apne released marks dekhe. Yeh ek assessment ka score hai. Semester ki official sheet qadam 18 mein publish hogi.
5. **Online MCQ quiz** ke liye teacher course ke LMS mein quiz ka waqt, sawal, options, sahi jawab aur points set karke publish kare. Sara apni registered class se quiz shuru karke diye hue waqt mein submit kare. System answers check karta hai. Agar teacher ne quiz ko course assessment se link kiya hai to score us assessment ke marks mein jata hai. Course result bhejne se pehle teacher gradebook mein entry milaye.
6. Semester bhar isi tarah har configured component poora karein. Misal ke taur par assignment ke 10 marks ka budget do assignments mein 5 aur 5 baant sakte hain. Attendance ke marks completed hazri se aate hain.

### 16. Imtihan se pehle admit card check karein

1. Sara **Student Portal → Exam Admit Card** khole. Portal current active semester ki fee clearance aur registered classes ki overall attendance dekhta hai. Default minimum **75%** hai. Zyada counted sessions wali class overall hisab mein zyada hissa rakhti hai.
2. Agar fee ka proof abhi *Submitted* hai to **Fees & Payments → Verify Fee Payments** ka faisla chahiye. Hazri kam ya ghalat lag rahi ho to student **My Attendance** mein course-wise entries dekhe aur us class ke teacher se milaye.
3. Eligible honay par admit card ki PDF le. Agar abhi koi counted attendance session hi nahin hai to is card ka maujooda check attendance **100%** maan kar chalta hai. Agar card par eligibility jaldi show ho to asal hazri **My Attendance** aur teacher ke completed sessions se dekhein.

## Result aur agla semester

### 17. Har class ka result teacher se reviewer tak pohanchayein

1. Teacher **Teacher Panel → Exams, Quizzes & Marks** mein class ke tamam students ki marks sheet dekhe. Har non-attendance component ke assessments ka combined weight uske approved marks ke barabar ho. Har registered student ke marks hon aur attendance gini gayi ho, agar scheme mein hazri ke marks hain. Draft attendance sessions complete karein ya ghalat session reason ke saath cancel karein.
2. Teacher course ka result review ke liye **submit** kare. Yeh poori class ke marks ka packet hai. Offering **Marks submitted** ho jaati hai aur review ke dauran teacher ki normal editing band ho jaati hai.
3. **Exams & Results → Check Teacher Marks** mein independent reviewer course, marks ki breakdown aur attendance ka saboot dekhe. Sab durust ho to approve kare. Masla ho to wajah ke saath return kare. Teacher phir correction karke dobara submit kare.
4. Approval ke baad offering **Reviewed** hoti hai. Sara ke **har registered course** ke liye yeh kaam poora karein. Sirf IT101 review hone par MTH101 ki kami semester sheet ko ab bhi rok sakti hai. Assigned teacher apni class ki submission ka reviewer nahin ban sakta.

### 18. Student ki semester sheet approve aur publish karein

1. **Exams & Results → Approve & Publish Results** mein Sara ki sahi term aur semester wali row par **Open semester sheet** kholein. Yahan har course ka reviewed record ek student ke liye jama hota hai. Screen jo kami bataye, us course ke teacher ya reviewer ko wapas bhejein.
2. Semester approve karne ke ikhtiyar wala independent shakhs, jaise HOD ya Academic Admin, course marks, total, percentage, grade aur SGPA mila kar review note likhe aur **Approve semester sheet** kare. Screen par **Approved / unpublished** aayega. Is waqt student abhi official sheet nahin dekh sakta.
3. Publication ka ikhtiyar rakhne wala independent admin **Publish approved result** kare. Is waqt student ki enrollment aur uski term active honi chahiye. Student ko notification milti hai. Yehi amal har enrolled student ki sheet ke liye hota hai.
4. Student **Results & GPA History → View published sheet** khole. Admin **Exams & Results → View Student Results** mein semester list, selected semester ki course detail aur us student ke tamam subjects ka record dekh sakta hai. Jab offering ke tamam enrolled students ke semester results publish ho jaate hain, offering **Completed** hoti hai.
5. Published teacher-managed record mein waqai correction chahiye to iski ijazat wala operator **Approve & Publish Results** ki correction screen par wajah ke saath kare. Audit mein kis ne kya badla aur pehle aur baad ki values save hoti hain. Purane result ki correction baad wale cumulative hisab par bhi asar kar sakti hai.

### 19. SGPA, degree progress aur transcript parhein

| Student kahan dekhe | Kya samjhe |
| --- | --- |
| **Semester result sheet** | Har course ki assessment breakdown, percentage, grade aur pass/fail isi semester ke hain. Ek subject fail ho to semester ke record par **Fail** aa sakta hai. Saath backlog count batata hai kitne courses clear karne hain. Baqi pass courses apni jagah clear rehte hain. |
| **SGPA** | Sirf ek semester ke grade points ko unke credit hours ke mutabiq jora jata hai. 3-credit IT101 mein 4.00 aur 3-credit MTH101 mein 0.00 hon to SGPA **(3 × 4 + 3 × 0) ÷ 6 = 2.00** hai. |
| **Results & GPA History → Overall degree progress** | Yahan ab tak ke published semesters, current CGPA, passed credits aur baqi backlog dikhta hai. CGPA ka hisab course credits se hota hai. Naya semester publish ho to woh bhi shamil hota hai. Maujooda repeat policy mein ek course ki baad ki published koshish uski pehli koshish ki jagah leti hai. |
| **Official Transcript** | Published semesters ke cleared subjects ek jagah milte hain. Failed attempt ki row transcript par chhup jati hai. Baad mein clear kiya course repeat ke nishan ke saath dikhai deta hai. Ek hi course ke credits earned total mein ek martaba gine jaate hain. Transfer credits hon to alag pehchan ke saath total mein shamil hote hain. |

Sara **Official Transcript → Download Official PDF** se A4 portrait document le sakti hai. **Print Page** browser ka print dialog kholta hai. Transcript ka QR khol kar published record ki tasdeeq ki ja sakti hai. Semester sheet par failed attempt ki asal history phir bhi milti hai. *All published courses cleared* ka matlab ab tak publish shuda courses clear hain. Agar degree ke aur semesters baqi hain to woh abhi parhne hain.

**Sara ke repeat ka hisab samjhein.** Upar ki misaal mein Semester 1 ka SGPA 2.00 tha. Farz karein Semester 2 mein Sara 3-credit MTH101 repeat karke 3.00 leti hai aur ek naye 3-credit course mein 4.00. Semester 2 ka SGPA **3.50** hoga. Ab degree mein teen alag 3-credit courses ke grade points **4.00, 3.00 aur 4.00** hain. Naya CGPA **33 ÷ 9 = 3.67** hoga. Result publish hone par MTH101 backlog se clear ho jayega, aur Semester 1 ki sheet apne waqt ka record dikhayegi.

### 20. Promote karein, aglay courses chunwayein aur purani term band karein

1. **Admin** aglay term ke liye qadam 3, 6, 7, 8 aur 9 check kare. Misaal **Spring 2027**, **BSIT Semester 2** ka approved plan aur **IT-A** ki active teacher-assigned required classes. Purane department, student aur teacher profiles phir se banane ki zaroorat nahin hai.
2. **Students → Semester Enrollments** mein Sara ki current **Active** row khole aur promotion action chune. Screen ka message parhein. Default rule mein current semester ka **published result** aur isi enrollment ki **fully approved fee invoice** chahiye. Fee missing, unpaid, partial, rejected ya awaiting review ho to wajah yahin dikhti hai. Lectures lene aur exams pass karne ke baad bhi fee clearance chahiye.
3. **Target term** active ho aur uski shuruat purani term ki shuruat ke baad ho. Agla semester hi chunein. Ek fail subject ke saath promotion ho sakti hai jab baqi sharaait poori hon. **Promote Student** karein. Purani row **Promoted**, nayi row **Active** honi chahiye.
4. Promotion Sara ki **nayi semester placement** banati hai. Ab Sara khud **Student Portal → Register Courses** mein Semester 2 ke available courses chun kar save kare. Agar promotion ke foran baad **My Enrolled Courses** khaali hai to sab se pehle yahi screen khole.
5. Agar Sara MTH101 mein fail thi to yeh **backlog** hai. Agar next term aur section ki munasib repeat class pehle se hai to woh use hoti hai. Warna system eligible purani class se active course aur linked teacher ko nayi term mein carry forward kar sakta hai. Sara repeat ab chun sakti hai ya kisi baad ki munasib term mein le sakti hai. Repeat ke credits bhi semester load aur tuition mein aate hain. Agar option na aaye to admin **Classes → Active Class Offerings** mein course, term, program, section, active status aur teacher dekhe. Nayi repeat class ki apni scheme aur timetable bhi tayyar kare.
6. Sara **My Enrolled Courses**, **My Timetable** aur nayi fee invoice milaye. Naye semester mein fees, teaching, hazri, result review aur publication ka wohi chakkar chalega. Agle academic year mein jaane par pehle naya year banayein, phir uski term.
7. Purani term ko **Academic → Years & Semesters** mein tab **Closed** karein jab uski **tamam offerings Completed** hon. Closed term read-only hoti hai. Promotion ka aakhri configured marhala **Semester 8** hai. Aakhri result ke baad **Results & GPA History** mein outstanding courses aur **Official Transcript** mein earned credits dekhein.

## Rozmarra madad

### Office mein record, khabar aur faisla kahan dhoondein

| Zaroorat | Screen aur istemal |
| --- | --- |
| Kisi student ya class ko jaldi dhoondna | **Students → All Students** mein REG number, naam, email ya phone type karte hi list filter hoti hai. **Semester Enrollments**, **Teachers**, **Subjects & Courses**, **Departments**, **Class Sections** aur **Campus Events** ki search mein us list se mutalliq lafz likhein. |
| Kayi records ek saath darj karna | **Students → All Students** aur **Teachers** mein CSV template, import aur export milte hain. CSV ek spreadsheet file hai. Isi screen ka template lein, uske column names qayam rakhein aur import ke baad added/skipped rows ka paigham parhein. Imported profile ka login aur class placement alag se check karein. |
| Campus ka event darj karna | **Campus Events** mein event ki details aur tareekh darj karein. Kisi course ka weekly lecture schedule karne ke liye **Classes → Class Timetable** kholein. |
| Nayi update dekhna | Upar bell kholein. Course assignment Ali ko, leave ka faisla Sara ko, fee proof ki khabar academic admins aur HOD ko aur published result mutalliq student ko milta hai. Live service chal rahi ho to bell baghair page reload update hoti hai. Student pichli updates **Notifications** mein bhi dekh sakta hai. |
| Term ki halat dekhna | **Reports & Logs → Academic Reports** mein term aur attendance threshold chunein. Teacher workload, hazri ki kami, published result summary aur promotion-eligible students dekhein. Promotion ka faisla individual enrollment par karein. |
| Pichli tabdeeli samajhna | **Reports & Logs → Activity & Change Logs** aur result ki audit history mein waqt, shakhs, action, wajah aur saved **Before / After** kholein. Misal ke taur par **Reviewed → Completed** class ke status ki tabdeeli hai. |

### Agar agla qadam ruk jaye

| Screen par kya ho raha hai | Pehle yeh dekhein |
| --- | --- |
| Naye setup ke bawajood public home page par students ya programs ke baray numbers hain | Home page par kuch counters ke liye pehle se tay display values bhi hain. Apne asal records ki tadaad ke liye admin ki **Students → All Students** aur **Academic → Degree Programs** lists dekhein. |
| Applicant ko program, ya admin ko plan list mein nahin mil raha | Program active aur sahi department ka hai? Plan sahi semester aur program ke liye **Approved** hai? |
| Teacher dropdown khaali hai | **Teachers** mein profile bana hai? Uske saath Teacher role wala login linked hai? Sirf **User Accounts** mein naam dekhna kaafi nahin. |
| Semester enrollment par required class missing hai | **Classes → Active Class Offerings** mein sahi term aur IT-A filter lagayein. Course active ho aur uski approved plan wali class ko teacher mila ho. |
| Fee invoice nahin milti | Finance BSIT aur us term ka active structure check kare. Phir Sara apni active enrollment ke saath **Fee Challan & Payments** khole taake invoice generate ho sake. |
| Assignment nazar aa rahi hai magar upload band hai | Course registration, active term/enrollment, teacher ka submission option aur deadline ka exact waqt dekhein. |
| Teacher result submit nahin kar pa raha | Scheme approval, har component ka total weight, har student ke marks aur adhoori attendance sessions check karein. |
| Teacher ne marks release kiye magar student ko semester result nahin mil raha | **Exams & Results → Check Teacher Marks** mein har course approve hua? Phir **Exams & Results → Approve & Publish Results** mein Sara ki apni sheet **Published** hui? |
| Promotion par fee ka message hai | Sara ki **usi semester invoice** ka number aur approved amount milayein. Pending proof Finance dekhe. Rejected proof ki wajah student dekhe. Partial payment ho to baqi amount submit aur approve karwayein. |
| Naye semester mein purana failed subject nazar nahin aata | Purani koshish ka result published aur latest attempt fail hona chahiye. Sahi target term ki active repeat offering aur linked teacher dekhein. Pehle se registered ho gaya ho to **My Enrolled Courses** mein milega. |

### Pehla chakkar poora hua ya nahin

Practice ke liye alag training installation ya pehle se manzoor test records par Sara ki misaal chalayein. Har row mein nishan tab lagayein jab **doosri taraf** bhi natija mil jaye.

- [ ] Admin ne IT101 tayyar kiya. Ali ke panel mein Fall 2026, IT-A aur IT101 saath dikhte hain.
- [ ] Sara ka REG number aur active enrollment bana. Sara ko course dikh raha hai aur Ali ki list mein Sara ka naam hai.
- [ ] Sara ne receipt bheji. Finance ko proof mila. Puri payment approve karne par Sara ki invoice **Approved** hai.
- [ ] Ali ne hazri complete ki aur assignment ki file share ki. Sara ko hazri aur sawal mile. Ali ko Sara ka jawab mila aur Sara ko released marks mile.
- [ ] Har class ka review hua. Sara ki sheet publish hui. **Results & GPA History** mein SGPA aur CGPA aur **Official Transcript** mein cleared subjects milte hain.
- [ ] Admin ne promote kiya. Sara ne agli term mein courses select kiye. Nayi class ki list aur naye semester ki fee mein sahi credit hours dikhte hain.
