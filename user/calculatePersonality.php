<?php
include "../config.php";
header("Content-Type: application/json");

$user_id = $_GET['user_id'];

$sql = "
SELECT
SUM(CASE WHEN s.category='EQ' THEN ua.score ELSE 0 END) eq_score,
SUM(CASE WHEN s.category='IQ' THEN ua.score ELSE 0 END) iq_score,
SUM(CASE WHEN s.category='AQ' THEN ua.score ELSE 0 END) aq_score,
SUM(CASE WHEN s.category='SQ' THEN ua.score ELSE 0 END) sq_score
FROM user_answers ua
JOIN scenarios s ON ua.scenario_id=s.id
WHERE ua.user_id=?
";

if(!isset($_GET['user_id']) || empty($_GET['user_id'])){
    die(json_encode([
        "error"=>"user_id kosong"
    ]));
}

$stmt = $conn->prepare($sql);
$stmt->bind_param("i",$user_id);
$stmt->execute();
$res = $stmt->get_result();
$row = $res->fetch_assoc();
$row = array_map(fn($v)=>$v ?? 0,$row);

function compareType($a, $b, $trueChar, $falseChar){
    if($a == $b){
        return rand(0,1) ? $trueChar : $falseChar;
    }
    return $a > $b ? $trueChar : $falseChar;
}

$mbti = implode('', [
    compareType($row['eq_score'],$row['iq_score'],'E','I'),
    compareType($row['iq_score'],$row['aq_score'],'L','O'),
    compareType($row['sq_score'],$row['aq_score'],'F','I'),
    compareType(
        $row['eq_score']+$row['iq_score'],
        $row['aq_score']+$row['sq_score'],
        'T','D'
    )
]);

$types = [
    'ELFT'=>[
    'personality'=>'The Vanguard',
    'archetype'=>'Strategic Pioneer',
    'personality_paragraph'=>'Anda adalah pemimpin alami dengan visi besar serta kemampuan membaca peluang strategis secara cepat.',
    'social_type'=>'Dominant Strategic Extrovert',
    'career'=>'Startup Founder, Product Director, Tech Strategist',
    'relationship'=>'Loyal dan bertumbuh bersama pasangan.',
    'weakness'=>'Terlalu dominan saat tekanan tinggi.',
    'hobby'=>'Strategic planning, coding systems',
    'self_improvement'=>'Latih empati mendalam.'
    ],

    'ELFD'=>[
    'personality'=>'The Catalyst',
    'archetype'=>'Dynamic Visionary',
    'personality_paragraph'=>'Anda adalah penggerak perubahan dengan energi sosial tinggi dan inspirasi besar.',
    'social_type'=>'Inspirational Connector',
    'career'=>'Brand Strategist, Growth Director',
    'relationship'=>'Ekspresif dan suportif.',
    'weakness'=>'Kadang impulsif.',
    'hobby'=>'Networking, public speaking',
    'self_improvement'=>'Belajar refleksi mendalam.'
    ],

    'ELOT'=>[
    'personality'=>'The Commander',
    'archetype'=>'Decisive Architect',
    'personality_paragraph'=>'Anda memiliki ketegasan logis dan kemampuan mengeksekusi keputusan kompleks.',
    'social_type'=>'Assertive Executor',
    'career'=>'CEO, Systems Director',
    'relationship'=>'Protektif dan tegas.',
    'weakness'=>'Kurang fleksibel.',
    'hobby'=>'Strategy games',
    'self_improvement'=>'Belajar kompromi.'
    ],

    'ELOD'=>[
    'personality'=>'The Innovator',
    'archetype'=>'Creative Strategist',
    'personality_paragraph'=>'Anda kreatif, cepat beradaptasi, dan melihat peluang tersembunyi.',
    'social_type'=>'Adaptive Visionary',
    'career'=>'Creative Director, Product Designer',
    'relationship'=>'Dinamis dan spontan.',
    'weakness'=>'Sulit konsisten.',
    'hobby'=>'Prototyping',
    'self_improvement'=>'Bangun disiplin.'
    ],

    'EIFT'=>[
    'personality'=>'The Guardian',
    'archetype'=>'Reliable Executor',
    'personality_paragraph'=>'Anda stabil, terorganisir, dan sangat dapat diandalkan.',
    'social_type'=>'Protective Organizer',
    'career'=>'Operations Manager',
    'relationship'=>'Setia dan suportif.',
    'weakness'=>'Resisten perubahan.',
    'hobby'=>'Routine optimization',
    'self_improvement'=>'Latih fleksibilitas.'
    ],

    'EIFD'=>[
    'personality'=>'The Harmonizer',
    'archetype'=>'Social Integrator',
    'personality_paragraph'=>'Anda menjaga keseimbangan sosial dan menciptakan harmoni.',
    'social_type'=>'Empathic Connector',
    'career'=>'HR Specialist',
    'relationship'=>'Hangat dan perhatian.',
    'weakness'=>'Sulit berkata tidak.',
    'hobby'=>'Community activities',
    'self_improvement'=>'Perkuat boundaries.'
    ],

    'EIIT'=>[
    'personality'=>'The Analyst',
    'archetype'=>'Systematic Optimizer',
    'personality_paragraph'=>'Anda teliti dan ahli memperbaiki sistem kompleks.',
    'social_type'=>'Analytical Executor',
    'career'=>'Data Engineer',
    'relationship'=>'Logis namun setia.',
    'weakness'=>'Over-analysis.',
    'hobby'=>'Logic puzzles',
    'self_improvement'=>'Action faster.'
    ],

    'EIID'=>[
    'personality'=>'The Dreamer',
    'archetype'=>'Adaptive Explorer',
    'personality_paragraph'=>'Anda imajinatif dan penuh eksplorasi kreatif.',
    'social_type'=>'Creative Wanderer',
    'career'=>'Creative Developer',
    'relationship'=>'Romantis idealis.',
    'weakness'=>'Kurang fokus.',
    'hobby'=>'Art & coding',
    'self_improvement'=>'Build consistency.'
    ],

    'ILFT'=>[
    'personality'=>'The Strategist',
    'archetype'=>'Calculated Builder',
    'personality_paragraph'=>'Anda memikirkan langkah jauh ke depan dengan akurasi tinggi.',
    'social_type'=>'Reserved Planner',
    'career'=>'Business Architect',
    'relationship'=>'Dalam dan stabil.',
    'weakness'=>'Kaku.',
    'hobby'=>'Forecasting',
    'self_improvement'=>'Open spontaneity.'
    ],

    'ILFD'=>[
    'personality'=>'The Diplomat',
    'archetype'=>'Reflective Mediator',
    'personality_paragraph'=>'Anda reflektif dan ahli menjembatani konflik.',
    'social_type'=>'Quiet Mediator',
    'career'=>'Negotiator',
    'relationship'=>'Supportive.',
    'weakness'=>'Avoid confrontation.',
    'hobby'=>'Writing',
    'self_improvement'=>'Assertiveness.'
    ],

    'IOLT'=>[
    'personality'=>'The Architect',
    'archetype'=>'Master Designer',
    'personality_paragraph'=>'Anda membangun struktur besar dengan presisi logis.',
    'social_type'=>'Visionary Introvert',
    'career'=>'Software Architect',
    'relationship'=>'Selective but loyal.',
    'weakness'=>'Detached.',
    'hobby'=>'System design',
    'self_improvement'=>'Express emotions.'
    ],

    'IOLD'=>[
    'personality'=>'The Creator',
    'archetype'=>'Experimental Visionary',
    'personality_paragraph'=>'Anda penuh ide baru dan eksplorasi intelektual.',
    'social_type'=>'Inventive Explorer',
    'career'=>'R&D Innovator',
    'relationship'=>'Independent.',
    'weakness'=>'Inconsistent.',
    'hobby'=>'Experiments',
    'self_improvement'=>'Execution.'
    ],

    'IIFT'=>[
    'personality'=>'The Sage',
    'archetype'=>'Reflective Architect',
    'personality_paragraph'=>'Pemikir mendalam dengan wawasan besar.',
    'social_type'=>'Analytical Introvert',
    'career'=>'Research Scientist',
    'relationship'=>'Loyal.',
    'weakness'=>'Overthinking.',
    'hobby'=>'Deep reading',
    'self_improvement'=>'Take action.'
    ],

    'IIFD'=>[
    'personality'=>'The Counselor',
    'archetype'=>'Insightful Mentor',
    'personality_paragraph'=>'Anda memahami emosi manusia secara mendalam.',
    'social_type'=>'Sensitive Guide',
    'career'=>'Psychologist',
    'relationship'=>'Empathic.',
    'weakness'=>'Emotional exhaustion.',
    'hobby'=>'Reflection',
    'self_improvement'=>'Self-boundaries.'
    ],

    'IOIT'=>[
    'personality'=>'The Explorer',
    'archetype'=>'Adaptive Builder',
    'personality_paragraph'=>'Anda fleksibel menghadapi tantangan baru.',
    'social_type'=>'Independent Adapter',
    'career'=>'Innovation Consultant',
    'relationship'=>'Needs freedom.',
    'weakness'=>'Avoid routine.',
    'hobby'=>'Exploration',
    'self_improvement'=>'Consistency.'
    ],

    'IOID'=>[
    'personality'=>'The Adventurer',
    'archetype'=>'Limitless Creator',
    'personality_paragraph'=>'Anda spontan, kreatif, dan berani mencoba hal baru.',
    'social_type'=>'Creative Free Spirit',
    'career'=>'Creative Technologist',
    'relationship'=>'Dynamic.',
    'weakness'=>'Restless.',
    'hobby'=>'Travel projects',
    'self_improvement'=>'Long-term focus.'
    ],
    
    'EOID'=>[
    'personality'=>'The Visionary',
    'archetype'=>'Future Architect',
    'personality_paragraph'=>'Anda visioner, kreatif, dan mampu melihat peluang masa depan dengan sangat jelas.',
    'social_type'=>'Inventive Connector',
    'career'=>'Innovation Strategist',
    'relationship'=>'Inspiratif namun independen.',
    'weakness'=>'Kadang terlalu fokus pada ide besar.',
    'hobby'=>'Future design thinking',
    'self_improvement'=>'Perkuat konsistensi eksekusi.'
    ],
];

$fallbackTypes = [
    [
    'personality'=>'The Mediator',
    'archetype'=>'Balanced Thinker',
    'personality_paragraph'=>'Anda adalah pribadi yang seimbang dan mampu melihat banyak sudut pandang.',
    'social_type'=>'Adaptive Social Type',
    'career'=>'General Professional Roles',
    'relationship'=>'Harmonis dan stabil.',
    'weakness'=>'Kadang ragu mengambil keputusan.',
    'hobby'=>'Learning & observing',
    'self_improvement'=>'Tingkatkan kepercayaan diri.'
    ]
];

$type = $types[$mbti] ?? $fallbackTypes[array_rand($fallbackTypes)];

$scores = [
'EQ'=>$row['eq_score'],
'IQ'=>$row['iq_score'],
'AQ'=>$row['aq_score'],
'SQ'=>$row['sq_score']
];

arsort($scores);
$dominant = array_key_first($scores);

$dominantMap = [
    'EQ' => 'Emotional Intelligence',
    'IQ' => 'Intellectual Intelligence',
    'AQ' => 'Adversity Intelligence',
    'SQ' => 'Spiritual Intelligence'
];

$dominantKey = array_key_first($scores);
$dominant = $dominantMap[$dominantKey];

$recommendations = [
    'EQ'=>[
    'Develop emotional resilience under pressure',
    'Strengthen empathy-based leadership',
    'Master conflict resolution strategies',
    'Practice mentoring and coaching others',
    'Build stronger collaborative influence',
    'Enhance communication intelligence',
    'Improve relationship-building skills',
    'Lead with emotional awareness',
    'Develop trust-centered leadership',
    'Master interpersonal adaptability',
    'Strengthen motivational speaking',
    'Refine active listening',
    'Build compassionate decision-making',
    'Improve emotional regulation',
    'Expand social-empathy intelligence',
    'Lead team harmony initiatives',
    'Develop people-first strategy execution',
    'Master emotional diplomacy',
    'Build psychological leadership presence',
    'Strengthen emotional adaptability'
    ],

    'IQ'=>[
    'Advance analytical decision-making',
    'Master systems-level problem solving',
    'Deepen strategic thinking',
    'Build technical innovation expertise',
    'Improve logic frameworks',
    'Master structured experimentation',
    'Enhance critical reasoning',
    'Develop predictive analysis skill',
    'Strengthen technical leadership',
    'Improve algorithmic thinking',
    'Build intellectual discipline',
    'Advance data-driven execution',
    'Strengthen architecture design skill',
    'Master optimization systems',
    'Enhance logical adaptability',
    'Develop precision planning',
    'Improve abstraction thinking',
    'Build innovation strategy',
    'Advance conceptual design',
    'Strengthen research mastery'
    ],

    'AQ'=>[
    'Develop resilience in uncertainty',
    'Master rapid adaptation strategies',
    'Strengthen pressure recovery',
    'Practice high-change execution',
    'Build flexibility in leadership',
    'Develop obstacle-navigation skill',
    'Train strategic pivots',
    'Enhance uncertainty tolerance',
    'Master challenge-based learning',
    'Improve recovery intelligence',
    'Build adaptive resilience',
    'Strengthen disruption response',
    'Develop experimental confidence',
    'Enhance failure-recovery cycles',
    'Master dynamic adjustment',
    'Improve crisis adaptability',
    'Build resilience discipline',
    'Strengthen reinvention skill',
    'Train growth-through-adversity',
    'Advance adaptive innovation'
    ],

    'SQ'=>[
    'Strengthen meaningful connections',
    'Develop collaborative diplomacy',
    'Improve network intelligence',
    'Master ethical influence',
    'Enhance social strategy execution',
    'Build trust ecosystems',
    'Improve cultural adaptability',
    'Strengthen group facilitation',
    'Develop social awareness',
    'Master organizational harmony',
    'Advance relational intelligence',
    'Improve influence-building skill',
    'Strengthen cooperative leadership',
    'Build strategic partnerships',
    'Enhance community impact',
    'Develop social credibility',
    'Master team synergy',
    'Strengthen collective problem-solving',
    'Advance shared-vision leadership',
    'Build inclusive leadership presence'
    ]
];

$finalRecommendation = $recommendations[$dominantKey][array_rand($recommendations[$dominantKey])];

$save = $conn->prepare("
INSERT INTO personality_results (
    user_id,
    mbti_code,
    personality,
    archetype,
    personality_paragraph,
    social_type,
    career,
    relationship,
    weakness,
    hobby,
    self_improvement,
    dominant_intelligence,
    recommendations
)
VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?)
");

$save->bind_param(
    "issssssssssss",
    $user_id,
    $mbti,
    $type['personality'],
    $type['archetype'],
    $type['personality_paragraph'],
    $type['social_type'],
    $type['career'],
    $type['relationship'],
    $type['weakness'],
    $type['hobby'],
    $type['self_improvement'],
    $dominant,
    $finalRecommendation
);

if(!$save->execute()){
    die(json_encode([
        "execute_error"=>$save->error
    ]));
}

echo json_encode([
    'mbti_code'=>$mbti,
    'personality'=>$type['personality'],
    'archetype'=>$type['archetype'],
    'personality_paragraph'=>$type['personality_paragraph'] ?? '',
    'social_type'=>$type['social_type'] ?? '',
    'career'=>$type['career'] ?? '',
    'relationship'=>$type['relationship'] ?? '',
    'weakness'=>$type['weakness'] ?? '',
    'hobby'=>$type['hobby'] ?? '',
    'self_improvement'=>$type['self_improvement'] ?? '',
    'dominant_intelligence'=>$dominant,
    'recommendations'=>$finalRecommendation
]);