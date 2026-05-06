/*
 Navicat Premium Dump SQL

 Source Server         : self
 Source Server Type    : MySQL
 Source Server Version : 80045 (8.0.45)
 Source Host           : localhost:3306
 Source Schema         : health

 Target Server Type    : MySQL
 Target Server Version : 80045 (8.0.45)
 File Encoding         : 65001

 Date: 19/04/2026 19:45:50
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for diet_history
-- ----------------------------
DROP TABLE IF EXISTS `diet_history`;
CREATE TABLE `diet_history`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '饮食记录主键ID，自增',
  `user_id` int NULL DEFAULT NULL COMMENT '用户ID，外键，关联的是用户表',
  `recipe_id` int NULL DEFAULT NULL COMMENT '食谱ID，外键，关联的是食谱表',
  `detail` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '备注',
  `value` double NULL DEFAULT NULL COMMENT '摄入值，单位是g',
  `create_time` datetime NULL DEFAULT NULL COMMENT '记录时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 17 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin COMMENT = '饮食记录表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of diet_history
-- ----------------------------
INSERT INTO `diet_history` VALUES (8, 62, 2, '晚餐', 544, '2026-04-02 17:50:46');
INSERT INTO `diet_history` VALUES (9, 62, 2, '晚餐', 100, '2026-04-02 17:54:24');
INSERT INTO `diet_history` VALUES (10, 62, 2, '晚餐', 100, '2026-04-02 17:54:42');
INSERT INTO `diet_history` VALUES (12, 62, 2, '晚餐', 125, '2026-04-02 17:57:38');
INSERT INTO `diet_history` VALUES (13, 60, 17, '早餐', 100, '2026-04-19 17:10:52');
INSERT INTO `diet_history` VALUES (14, 60, 17, '午餐', 200, '2026-04-19 17:11:04');
INSERT INTO `diet_history` VALUES (16, 60, 17, '晚餐', 150, '2026-04-19 17:11:57');

-- ----------------------------
-- Table structure for evaluations
-- ----------------------------
DROP TABLE IF EXISTS `evaluations`;
CREATE TABLE `evaluations`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  `parent_id` int NULL DEFAULT NULL COMMENT '父级评论ID',
  `commenter_id` int NULL DEFAULT NULL COMMENT '评论者ID',
  `replier_id` int NULL DEFAULT NULL COMMENT '回复者ID',
  `content_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '内容类型',
  `content_id` int NULL DEFAULT NULL COMMENT '内容ID',
  `content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '评论内容',
  `create_time` datetime NULL DEFAULT NULL COMMENT '评论时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of evaluations
-- ----------------------------
INSERT INTO `evaluations` VALUES (2, 1, 62, NULL, 'HEALTH-NEWS', 1, '早餐加入菠菜、番茄等深色蔬菜，或搭配一小把蓝莓、草莓，可提供丰富的抗氧化物质，帮助清除代谢废物。上班族可提前准备蔬菜蛋卷，', '2026-04-27 20:45:53');
INSERT INTO `evaluations` VALUES (5, NULL, 62, NULL, 'HEALTH-NEWS', 2, '鸡肉：锅中倒油烧至六成热（筷子插入有', '2026-04-03 16:36:40');
INSERT INTO `evaluations` VALUES (6, 5, 62, NULL, 'HEALTH-NEWS', 2, '6456546', '2026-04-03 16:36:46');
INSERT INTO `evaluations` VALUES (7, NULL, 62, NULL, 'HEALTH-NEWS', 2, '倒油烧至六成热（筷子插入有细小气泡），放入鸡块炸至表面微黄后捞出；待油温升至八成热，复炸 1 分钟至金黄酥脆，捞出控油备用', '2026-04-04 13:44:28');
INSERT INTO `evaluations` VALUES (9, NULL, 63, NULL, 'HEALTH-NEWS', 6, '：锅中留少许底油，放入姜片、蒜末、葱段爆香，加入花椒和干辣椒段炒出辣味（注意小火避免炒糊），可加 1 勺豆瓣酱增加风味。\n翻炒入味：倒入炸好的鸡块，大火快速翻炒 2 分钟，让辣椒和花椒的香味裹满鸡肉，加少许生抽调味，最后撒上白芝麻和葱花翻炒均匀', '2026-04-05 16:36:17');
INSERT INTO `evaluations` VALUES (10, NULL, 62, NULL, 'HEALTH-NEWS', 7, ' + 水果能快速补充维生素。早餐加入菠菜、', '2026-04-05 18:03:51');
INSERT INTO `evaluations` VALUES (13, 12, 61, NULL, 'HEALTH-NEWS', 7, '或搭配一小把蓝莓、草莓，可提供丰富的抗氧化物质，帮助清除代谢废物。上班族可提前准备蔬菜蛋卷，搭配便携水果，轻松满足需求。', '2026-04-05 19:51:16');
INSERT INTO `evaluations` VALUES (14, NULL, 62, NULL, 'HEALTH-NEWS', 7, '**aaaaa', '2026-04-05 20:06:09');
INSERT INTO `evaluations` VALUES (15, NULL, 60, NULL, 'HEALTH-NEWS', 9, '好', '2026-04-18 17:33:30');

-- ----------------------------
-- Table structure for evaluations_upvote
-- ----------------------------
DROP TABLE IF EXISTS `evaluations_upvote`;
CREATE TABLE `evaluations_upvote`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '评论点赞表ID',
  `user_id` int NULL DEFAULT NULL COMMENT '用户ID',
  `evaluations_id` int NULL DEFAULT NULL COMMENT '点赞ID',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of evaluations_upvote
-- ----------------------------
INSERT INTO `evaluations_upvote` VALUES (1, 62, 3);
INSERT INTO `evaluations_upvote` VALUES (2, 61, 10);
INSERT INTO `evaluations_upvote` VALUES (3, 62, 10);
INSERT INTO `evaluations_upvote` VALUES (4, 61, 12);
INSERT INTO `evaluations_upvote` VALUES (5, 62, 11);
INSERT INTO `evaluations_upvote` VALUES (6, 62, 12);
INSERT INTO `evaluations_upvote` VALUES (7, 61, 15);

-- ----------------------------
-- Table structure for flow_index
-- ----------------------------
DROP TABLE IF EXISTS `flow_index`;
CREATE TABLE `flow_index`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '流量指标表主键ID，自增',
  `type` int NULL DEFAULT NULL COMMENT '流量类型（1：展现；2：浏览；3：点赞；4：收藏；5：停留）',
  `content_module` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '内容模块',
  `content_id` int NULL DEFAULT NULL COMMENT '内容ID，外键',
  `times` bigint NULL DEFAULT NULL COMMENT '停留时长（只有当流量类型是停留时，才需要设置这个字段）',
  `user_id` int NULL DEFAULT NULL COMMENT '用户ID，外键，关联的是用户表',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4675 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin COMMENT = '流量指标表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for health_model
-- ----------------------------
DROP TABLE IF EXISTS `health_model`;
CREATE TABLE `health_model`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '健康模型表主键ID，自增',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '模型名',
  `detail` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '模型简介',
  `icon_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '图标',
  `unit` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '单位',
  `symbol` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '符号',
  `normal_value` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '正常值范围，以英文逗号“,”进行分割',
  `user_id` int NULL DEFAULT NULL COMMENT '用户ID，外键，关联的是用户表',
  `is_global` tinyint(1) NULL DEFAULT NULL COMMENT '是否是全局模型',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 15 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin COMMENT = '健康模型表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of health_model
-- ----------------------------
INSERT INTO `health_model` VALUES (2, '心率', '心率是指心脏每分钟跳动的次数，是反映心血管功能的重要指标。正常成年人静息状态下心率一般在 60-100 次 / 分钟，运动员或长期锻炼者可能偏低，属于正常现象', '/api/v1.0/self-health-api/file/getFile?fileName=1753597325751rate.png', '次 / 分钟', 'HR', '60,100', 1, 0, '2026-04-05 14:22:07');
INSERT INTO `health_model` VALUES (4, '体重', '体重是反映人体骨骼、肌肉、脂肪等组织总量的指标，受年龄、性别、身高等因素影响。保持健康体重可降低糖尿病、心血管疾病等患病风险，建议定期监测并结合体脂率综合评估。', '/api/v1.0/self-health-api/file/getFile?fileName=1753670454370weight.png', '千克（kg）', 'BW', '50,90', 62, 1, '2026-04-05 10:41:42');
INSERT INTO `health_model` VALUES (5, '睡眠时长', '睡眠时长指全天累计睡眠的时间，成年人正常范围为 7-9 小时。充足的睡眠有助于恢复体力、巩固记忆、调节情绪，长期睡眠不足可能导致免疫力下降、注意力不集中等问题。', '/api/v1.0/self-health-api/file/getFile?fileName=1753670667959s1.png', '小时（h）', 'ST', '7,9', 62, 1, '2026-04-05 10:44:44');
INSERT INTO `health_model` VALUES (6, '身体质量指数（BMI）', 'BMI 是评估人体胖瘦程度和健康风险的指标，偏瘦：BMI ＜ 18.5，正常：18.5 ≤ BMI ≤ 23.9，超重：24.0 ≤ BMI ≤ 27.9，肥胖：BMI ≥ 28.0', '/api/v1.0/self-health-api/file/getFile?fileName=1753760115590BMI.png', '(该模型暂无数值单位)', 'BMI', '18.5,23.9', 1, 0, '2026-04-05 11:36:06');
INSERT INTO `health_model` VALUES (9, '血压【低压】', '血液在血管内流动时对血管壁的压力，分收缩压和舒张压', '/api/v1.0/self-health-api/file/getFile?fileName=1754393475022press.png', '毫米汞柱', 'BP', '60,90', NULL, 0, '2026-04-05 19:32:33');
INSERT INTO `health_model` VALUES (10, '血压【高压】', '血液在血管内流动时对血管壁的压力，分收缩压和舒张压', '/api/v1.0/self-health-api/file/getFile?fileName=1754393568189press.png', '毫米汞柱', 'BP', '90,140', NULL, 0, '2026-04-05 19:33:15');
INSERT INTO `health_model` VALUES (11, '血糖', '血液中的葡萄糖浓度，反映人体糖代谢水平', '/api/v1.0/self-health-api/file/getFile?fileName=1754393779064xt.png', '毫摩尔 / 升', 'BG', '3.9,6.1', NULL, 0, '2026-04-05 19:36:52');
INSERT INTO `health_model` VALUES (12, '血氧饱和度', '血液中氧气结合血红蛋白占总血红蛋白的百分比', '/api/v1.0/self-health-api/file/getFile?fileName=1754393859179xy.png', '%', 'SpO₂', '95,100', NULL, 0, '2026-04-05 19:38:04');
INSERT INTO `health_model` VALUES (13, '体脂率', '身体脂肪重量占总体重的百分比，评估肥胖程度的重要指标', '/api/v1.0/self-health-api/file/getFile?fileName=1754394064887tzi.png', '%', 'BF%', '18,25', NULL, 0, '2026-04-05 19:39:11');
INSERT INTO `health_model` VALUES (14, '午休时长', '午休时长，最佳睡眠时长半小时左右', '/api/v1.0/self-health-api/file/getFile?fileName=1754394071265s1.png', '小时（h）', 'ST', '0.5,0.6', 1, 0, '2026-04-05 19:40:56');

-- ----------------------------
-- Table structure for health_news
-- ----------------------------
DROP TABLE IF EXISTS `health_news`;
CREATE TABLE `health_news`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '健康资讯主键ID，自增',
  `type_id` int NULL DEFAULT NULL COMMENT '资讯分类ID，外键，资讯分类通过后端枚举类进行管理',
  `cover` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '资讯封面',
  `title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '标题',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL COMMENT '内容',
  `summary` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '摘要',
  `create_time` datetime NULL DEFAULT NULL COMMENT '发布时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 18 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin COMMENT = '健康资讯表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of health_news
-- ----------------------------
INSERT INTO `health_news` VALUES (1, 2, '/api/v1.0/self-health-api/file/getFile?fileName=1776575718841150933.png', '早餐吃不对，全天易疲惫？营养专家推荐 3 类黄金搭配', '<p><img src=\"/api/v1.0/self-health-api/file/getFile?fileName=1776575729173150933.png\" alt=\"/api/v1.0/self-health-api/file/getFile?fileName=1776575729173150933.png\" data-href=\"/api/v1.0/self-health-api/file/getFile?fileName=1776575729173150933.png\" style=\"width: 50%;\"/></p><p><span style=\"color: rgb(0, 0, 0); background-color: rgb(248, 244, 241); font-size: 24px;\">长期不吃早餐可能导致多种健康问题，包括代谢紊乱、消化系统疾病、心血管疾病等。</span></p><h3 style=\"text-align: start;\">1. 代谢和血糖波动</h3><p>不吃早餐会导致血糖水平不稳定，可能引发低血糖症状，如心悸、乏力、注意力不集中等。长期低血糖还可能对脑细胞造成损伤，影响认知功能和情绪稳定。</p><h3 style=\"text-align: start;\">2. 胆道疾病</h3><p>早晨空腹时，胆囊内的胆汁无法及时排出，可能导致胆固醇结晶，增加胆结石的风险。研究显示，长期不吃早餐的人群胆结石发病率比规律进食者高约20%。</p><h3 style=\"text-align: start;\">3. 消化系统问题</h3><p>不吃早餐可能导致胃酸分泌过多，刺激胃壁，引发胃炎或消化性溃疡。此外，空腹状态下，肠道蠕动减缓，可能增加便秘的风险。</p><h3 style=\"text-align: start;\">4. 心血管健康风险</h3><p>研究表明，不吃早餐与心血管疾病的发生风险增加有关。空腹状态下，血液黏稠度较高，缺乏能量来源可能导致坏胆固醇在血管内壁沉积，加速动脉硬化。</p><h3 style=\"text-align: start;\">5. 体重管理</h3><p>不吃早餐可能导致午餐和晚餐时的暴饮暴食，增加热量摄入，长期可能导致肥胖。研究发现，规律进食的人更容易控制体重，而不吃早餐的人则更容易偏向高热量食物。</p><h3 style=\"text-align: start;\">6. 免疫功能下降</h3><p>不吃早餐可能影响小肠对营养物质的吸收，降低免疫功能，增加感染的风险。</p><h3 style=\"text-align: start;\">结论</h3><p>虽然偶尔不吃早餐可能不会造成明显危害，但长期不吃早餐则可能对身体健康产生多方面的负面影响。因此，保持规律的饮食习惯，确保每天摄入早餐是非常重要的。</p>', '一顿优质早餐的基础，在于碳水化合物、蛋白质和膳食纤维三大营养素的科学配比。 碳水化合物是大脑和身体的“能量燃料”，能快速提升血糖水平，让人迅速恢复清醒；蛋白质则负责修复和构建身体组织，维持肌肉量，增强饱腹感；膳食纤维不仅能促进肠道蠕动，还能延缓碳水化合物的吸收，避免血糖剧烈波动。 这三者相互配合，才能为身体提供持续稳定的能量。 ', '2026-04-11 20:58:36');
INSERT INTO `health_news` VALUES (7, 1, '/api/v1.0/self-health-api/file/getFile?fileName=1776581486243sport.png', '有氧运动入门指南：从零开始的健康旅程', '<p><img src=\"/api/v1.0/self-health-api/file/getFile?fileName=1776582352107foot.png\" alt=\"/api/v1.0/self-health-api/file/getFile?fileName=1776582352107foot.png\" data-href=\"/api/v1.0/self-health-api/file/getFile?fileName=1776582352107foot.png\" style=\"width: 50%;\"/></p><p><span style=\"color: rgb(53, 55, 58); background-color: rgb(255, 255, 255);\">心血管运动通常称为有氧运动，对改善心脏健康、增强耐力和燃烧卡路里至关重要。如果您是有氧运动的新手，用适合初学者的运动起步，可以帮助您逐步培养锻炼习惯，而不会感到过于吃力。以下是非常适合初学者的一些有效有氧运动指南。</span></p><h2 style=\"text-align: start; line-height: 1.15;\">1.步行</h2><p style=\"text-align: start;\">步行是最简单易行的有氧运动之一。这种运动的冲击力小，对关节友好，几乎可以在任何地方进行。您不妨先从每周几次20-30分钟的快走开始，然后随着体能的提高，逐渐加快步伐、延长时间。</p><h2 style=\"text-align: start; line-height: 1.15;\">2.跳绳</h2><p style=\"text-align: start;\">跳绳是一种有趣又高效的有氧运动，可以在家里或户外进行。它有助于提高协调能力，还会燃烧大量的卡路里。刚开始时，您可以只跳1-2分钟，直到感觉更舒适，再逐渐延长跳绳时间。</p><h2 style=\"text-align: start; line-height: 1.15;\">3.骑自行车</h2><p style=\"text-align: start;\">骑自行车是另一种出色的低强度有氧运动，对膝盖也很友好。您可以选择在健身房使用健身车，或在户外骑行。建议每次骑行15-30分钟，并着重保持稳定的速度。</p><h2 style=\"text-align: start; line-height: 1.15;\">4.游泳</h2><p style=\"text-align: start;\">游泳是一种全身运动，对初学者特别有益，因为它对关节非常温和。它有助于提高耐力、增强肌肉力量和促进心血管健康。您可以先从在泳池中游几圈开始，再逐渐增加游泳的圈数和强度。</p><h2 style=\"text-align: start; line-height: 1.15;\">5.跳舞</h2><p style=\"text-align: start;\">跳舞是提高心率的一种有趣方式，它会让您在不知不觉中完成锻炼。无论是上舞蹈课、观看舞蹈视频跟练，还是在家里随着自己喜欢的音乐舞动，跳舞都是将有氧运动融入日常生活的一种绝佳方法。您可以从跳15-20分钟开始，再随着兴致渐浓增加时长。</p><p style=\"text-align: start;\">有氧运动是改善整体健康和体能的绝佳方式。作为初学者，您可以先从这些容易入门的运动开始，再逐渐增加强度和持续时长，从而增强自己的耐力和力量。记住，关键是找到自己喜欢的运动，并坚持不懈以取得长期成功。</p>', '如果您是有氧运动的新手，用适合初学者的运动起步，可以帮助您逐步培养锻炼习惯，而不会感到过于吃力。 以下是非常适合初学者的一些有效有氧运动指南。', '2026-04-11 21:26:22');
INSERT INTO `health_news` VALUES (8, 1, '/api/v1.0/self-health-api/file/getFile?fileName=1776582459884youyangshichang.png', '每周150分钟：科学解读有氧运动时长标准', '<h3>按运动目标划分</h3><ul><li><strong>减肥</strong>：一般建议每天进行 45-60 分钟的中等强度有氧运动。因为运动 30 分钟后，脂肪供能比例才会逐渐增加，达到 45-60 分钟时能消耗更多热量，更好地燃烧脂肪。比如慢跑、游泳等运动，以适当强度持续进行这个时长，减肥效果会比较明显。若配合力量训练，整体运动时长可控制在 60-80 分钟。</li><li><strong>增强心肺功能</strong>：每天 20-30 分钟的中等强度有氧运动即可，如快走、骑自行车等，每周进行 3-5 次，能有效提高心肺的机能，增强心脏的泵血能力和肺部的气体交换效率。</li><li><strong>提高耐力</strong>：如果想提高耐力，可从每天 30-45 分钟开始，随着身体适应逐渐增加到 60-90 分钟甚至更长，但要注意循序渐进，给身体足够的适应时间。像长跑、登山等运动都是不错的选择5。</li><li><strong>放松减压</strong>：进行 15-20 分钟的轻度有氧运动就有一定放松效果，如简单的瑜伽体式或悠闲散步。若时间允许，30 分钟左右效果会更好，能帮助身体和精神更好地放松。</li></ul><h3>按身体状况划分</h3><ul><li><strong>健康人群</strong>：</li><ul><li><strong>年轻人</strong>：身体机能好、恢复能力强，每天可进行 45 分钟至 90 分钟的有氧运动，如打篮球、踢足球等球类运动，或者高强度的跑步、游泳等，但也不宜过度疲劳，每周保持 4-5 次运动频率为宜。</li><li><strong>中年人</strong>：身体机能有所下降，建议每次进行 30-60 分钟的有氧运动，如慢跑、健身操等，每周 4-5 次，既能锻炼身体，又不会给身体造成太大负担。</li></ul></ul>', '有氧运动每天时长多长比较好？', '2026-04-11 21:27:29');
INSERT INTO `health_news` VALUES (9, 1, '/api/v1.0/self-health-api/file/getFile?fileName=1776579867106youyang.png', '室内有氧运动大全：下雨天也能保持活力', '<h3 style=\"text-align: start;\">1. 跳绳</h3><p><img src=\"/api/v1.0/self-health-api/file/getFile?fileName=1776580010860tiaosheng.png\" alt=\"/api/v1.0/self-health-api/file/getFile?fileName=1776580010860tiaosheng.png\" data-href=\"/api/v1.0/self-health-api/file/getFile?fileName=1776580010860tiaosheng.png\" style=\"width: 50%;\"/></p><p>跳绳是一项高效的有氧运动，只需一根跳绳和一块空地即可进行。它能有效提高心肺功能，增强身体协调性和节奏感。初学者可以从每天跳 5 组，每组 1 分钟开始，逐渐增加到每组 2-3 分钟，每日累计 10-15 分钟。</p><h3 style=\"text-align: start;\">2. 健身操</h3><p><img src=\"/api/v1.0/self-health-api/file/getFile?fileName=1776580303806jainshencao.png\" alt=\"/api/v1.0/self-health-api/file/getFile?fileName=1776580303806jainshencao.png\" data-href=\"/api/v1.0/self-health-api/file/getFile?fileName=1776580303806jainshencao.png\" style=\"width: 50%;\"/></p><p>健身操通过动感的节奏和丰富的动作组合，全面锻炼身体的各个部位。每次锻炼持续 30-45 分钟，每周坚持 4-5 次，能够改善体态，缓解压力。 </p><h3 style=\"text-align: start;\"> 3.瑜伽</h3><p><img src=\"/api/v1.0/self-health-api/file/getFile?fileName=1776580375867yujia.png\" alt=\"/api/v1.0/self-health-api/file/getFile?fileName=1776580375867yujia.png\" data-href=\"/api/v1.0/self-health-api/file/getFile?fileName=1776580375867yujia.png\" style=\"width: 50%;\"/></p><p>瑜伽结合了体式和呼吸调节，能够提高身体的柔韧性和心理放松。初学者可以从简单的体式入手，每周练习 3-4 次，长期练习能改善体态，增强关节稳定性。</p><h3 style=\"text-align: start;\">4. 原地高抬腿</h3><p><img src=\"/api/v1.0/self-health-api/file/getFile?fileName=1776581112591gaotaitui.png\" alt=\"/api/v1.0/self-health-api/file/getFile?fileName=1776581112591gaotaitui.png\" data-href=\"/api/v1.0/self-health-api/file/getFile?fileName=1776581112591gaotaitui.png\" style=\"width: 50%;\"/></p><p>原地高抬腿是一种简单易行的运动，能快速提升心率，增强心肺功能。它主要锻炼大腿和臀部肌肉，适合在家中进行。</p><h3 style=\"text-align: start;\">5.开合跳</h3><p><img src=\"/api/v1.0/self-health-api/file/getFile?fileName=1776581217458kaihetiao.png\" alt=\"/api/v1.0/self-health-api/file/getFile?fileName=1776581217458kaihetiao.png\" data-href=\"/api/v1.0/self-health-api/file/getFile?fileName=1776581217458kaihetiao.png\" style=\"width: 50%;\"/></p><p>开合跳通过四肢同步开合的动作刺激全身肌肉群，适合作为热身或间歇训练项目。它对空间要求低，能有效提升心肺功能。</p><h3 style=\"text-align: start;\">6. 爬楼梯</h3><p>利用住宅楼梯进行上下往返训练，能显著增强下肢力量与心肺耐力。建议采用一步两阶的方式增加强度。 </p>', '室内有氧运动包括跳绳、健身操、瑜伽、原地高抬腿等，适合在家中进行，能有效提升心肺功能和燃烧脂肪。', '2026-04-11 21:28:16');
INSERT INTO `health_news` VALUES (10, 5, '/api/v1.0/self-health-api/file/getFile?fileName=1776583946384baota.png', '均衡饮食金字塔：每日食物摄入建议', '<p style=\"text-indent: 2em; text-align: start;\"><img src=\"/api/v1.0/self-health-api/file/getFile?fileName=1776584031056guwu.png\" alt=\"/api/v1.0/self-health-api/file/getFile?fileName=1776584031056guwu.png\" data-href=\"/api/v1.0/self-health-api/file/getFile?fileName=1776584031056guwu.png\" style=\"width: 50%;\"></p><p style=\"text-indent: 2em; text-align: start;\"><strong>第一层：谷薯类食物</strong></p><p style=\"text-indent: 2em; text-align: justify;\">谷薯类是膳食能量的主要来源（碳水化合物提供总能量的50%~65%），也是多种微量营养素和膳食纤维的良好来源。膳食指南中推荐2岁以上健康人群的膳食应做到食物多样、合理搭配。谷类为主是合理膳食的重要特征。在1600~2400kcal能量需要量水平下的一段时间内，建议成年人每人每天摄入谷类200~300g，其中包含全谷物和杂豆类50~150g；另外，薯类50~100g，从能量角度，相当于15~35g大米。</p><p style=\"text-indent: 2em; text-align: justify;\">谷类、薯类和杂豆类是碳水化合物的主要来源。谷类包括小麦、稻米、玉米、高粱等及其制品，如米饭、馒头、烙饼、面包、饼干、麦片等。全谷物保留了天然谷物的全部成分，是理想膳食模式的重要组成，也是膳食纤维和其他营养素的来源。杂豆包括大豆以外的其他干豆类，如红小豆、绿豆、芸豆等。我国传统膳食中整粒的食物常见的有小米、玉米、绿豆、红豆、荞麦等，现代加工产品有燕麦片等，因此把杂豆与全谷物归为一类。2岁以上人群都应保证全谷物的摄入量，以此获得更多营养素、膳食纤维和健康益处。薯类包括马铃薯、红薯等，可替代部分主食。</p><p style=\"text-indent: 2em; text-align: justify;\"><img src=\"/api/v1.0/self-health-api/file/getFile?fileName=1776584089793baotashucai.png\" alt=\"/api/v1.0/self-health-api/file/getFile?fileName=1776584089793baotashucai.png\" data-href=\"/api/v1.0/self-health-api/file/getFile?fileName=1776584089793baotashucai.png\" style=\"width: 50%;\"></p><p style=\"text-indent: 2em; text-align: start;\"><strong>第二层：蔬菜水果</strong></p><p style=\"text-indent: 2em; text-align: justify;\">蔬菜水果是膳食指南中鼓励多摄入的两类食物。在1600~2400kcal能量需要量水平下，推荐成年人每天蔬菜摄入量至少达到300g，水果200~350g。蔬菜水果是膳食纤维、微量营养素和植物化学物的良好来源。蔬菜包括嫩茎、叶、花菜类、根菜类、鲜豆类、茄果瓜菜类、葱蒜类、菌藻类及水生蔬菜类等。深色蔬菜是指深绿色、深黄色、紫色、红色等有颜色的蔬菜，每类蔬菜提供的营养素略有不同，深色蔬菜一般富含维生素、植物化学物和膳食纤维，推荐每天占总体蔬菜摄入量的1/2以上。</p><p style=\"text-indent: 2em; text-align: justify;\">水果多种多样，包括仁果、浆果、核果、柑橘类、瓜果及热带水果等。推荐吃新鲜水果，在鲜果供应不足时可选择一些含糖量低的干果制品和纯果汁。</p><p style=\"text-indent: 2em; text-align: justify;\"><img src=\"/api/v1.0/self-health-api/file/getFile?fileName=1776584142927baotayurou.png\" alt=\"/api/v1.0/self-health-api/file/getFile?fileName=1776584142927baotayurou.png\" data-href=\"/api/v1.0/self-health-api/file/getFile?fileName=1776584142927baotayurou.png\" style=\"width: 50%;\"></p><p style=\"text-indent: 2em; text-align: start;\"><strong>第三层：鱼、禽、肉、蛋等动物性食物</strong></p><p style=\"text-indent: 2em; text-align: justify;\">鱼、禽、肉、蛋等动物性食物是膳食指南推荐适量食用的食物。在1600~2400kcal能量需要量水平下，推荐每天鱼、禽、肉、蛋摄入量共计120~200g。</p><p style=\"text-indent: 2em; text-align: justify;\">新鲜的动物性食物是优质蛋白质、脂肪和脂溶性维生素的良好来源，建议每天畜禽肉的摄入量为40~75g，少吃加工类肉制品。目前我国汉族居民的肉类摄入以猪肉为主，且增长趋势明显。猪肉含脂肪较高，应尽量选择瘦肉或禽肉。常见的水产品包括鱼、虾、蟹和贝类，此类食物富含优质蛋白质、脂类、维生素和矿物质，推荐每天摄入量为40~75g，有条件可以优先选择。蛋类包括鸡蛋、鸭蛋、鹅蛋、鹌鹑蛋、鸽子蛋及其加工制品，蛋类的营养价值较高，推荐每天1个鸡蛋（相当于50g左右），吃鸡蛋不能丢弃蛋黄，蛋黄含有丰富的营养成分，如胆碱、卵磷脂、胆固醇、维生素A、叶黄素、锌、B族维生素等，无论对多大年龄人群都具有健康益处。</p><p style=\"text-indent: 2em; text-align: start;\"><strong>第四层：奶类、大豆和坚果</strong></p><p style=\"text-indent: 2em; text-align: justify;\">奶类和豆类是鼓励多摄入的食物。奶类、大豆和坚果是蛋白质和钙的良好来源，营养素密度高。在1600~2400kcal能量需要量水平下，推荐每天应摄入至少相当于鲜奶300g的奶类及奶制品。在全球奶制品消费中，我国居民摄入量一直很低，多吃各种各样的乳制品，有利于提高乳类摄入量。</p><p style=\"text-indent: 2em; text-align: justify;\">大豆包括黄豆、黑豆、青豆，其常见的制品如豆腐、豆浆、豆腐干及千张等。坚果包括花生、葵花子、核桃、杏仁、榛子等，部分坚果的营养价值与大豆相似，富含必需脂肪酸和必需氨基酸。推荐大豆和坚果摄入量共为25~35g，其他豆制品摄入量需按蛋白质含量与大豆进行折算。坚果无论作为菜肴还是零食，都是食物多样化的良好选择，建议每周摄入70g左右（相当于每天10g左右）。</p><p style=\"text-indent: 2em; text-align: start;\"><strong>第五层：烹调油和盐</strong></p><p style=\"text-indent: 2em; text-align: justify;\">油盐作为烹饪调料必不可少，但建议尽量少用。推荐成年人平均每天烹调油不超过25~30g，食盐摄入量不超过5g。按照DRIs的建议，1~3岁人群膳食脂肪供能比应占膳食总能量35%；4岁以上人群占20%~30%。在1600~2400kcal能量需要量水平下脂肪的摄入量为36~80g。其他食物中也含有脂肪，在满足平衡膳食模式中其他食物建议量的前提下，烹调油需要限量。按照25~30g计算，烹调油提供10%左右的膳食能量。烹调油包括各种动植物油，植物油如花生油、大豆油、菜籽油、葵花籽油等，动物油如猪油、牛油、黄油等。烹调油也要多样化，应经常更换种类，以满足人体对各种脂肪酸的需要。</p><p style=\"text-indent: 2em; text-align: justify;\">我国居民食盐用量普遍较高，盐与高血压关系密切，限制食盐摄入量是我国长期行动目标。除了少用食盐外，也需要控制隐形高盐食品的摄入量。</p><p style=\"text-indent: 2em; text-align: justify;\">酒和添加糖不是膳食组成的基本食物，烹饪使用和单独食用时也都应尽量避免。</p><p style=\"text-indent: 2em; text-align: justify;\"><br></p>', '宝塔共分5层，各层面积大小不同，体现了5大类食物和食物量的多少。5大类食物包括谷薯类、蔬菜水果、畜禽鱼蛋奶类、大豆和坚果类以及烹调用油盐。食物量是根据不同能量需要量水平设计，宝塔旁边的文字注释，标明了在1600~2400kcal能量需要量水平时，一段时间内成年人每人每天各类食物摄入量的建议值范围。', '2026-04-11 21:28:57');
INSERT INTO `health_news` VALUES (11, 3, '/api/v1.0/self-health-api/file/getFile?fileName=1776579387197mingxiang.png', '冥想有什么好处，长期坚持有什么变化？', '<p><img src=\"/api/v1.0/self-health-api/file/getFile?fileName=1776579535961mingxiang2.png\" alt=\"/api/v1.0/self-health-api/file/getFile?fileName=1776579535961mingxiang2.png\" data-href=\"/api/v1.0/self-health-api/file/getFile?fileName=1776579535961mingxiang2.png\" style=\"\"/></p><h2 style=\"text-align: start; line-height: 1.5;\">什么是冥想？</h2><p style=\"text-align: start;\">在许多人眼里，冥想看起来就像是坐着发愣出神，</p><p style=\"text-align: start;\">闭上眼睛全身放轻松，然后等到意识逐渐模糊后沉沉入睡。</p><p style=\"text-align: start;\">但实际上冥想恰好和表面上看起来的发呆放空不同，需要将注意力放在身体上，观察并感受身体此时此刻的状态。</p><h2 style=\"text-align: start; line-height: 1.5;\"><strong>长期坚持冥想会有什么变化?</strong></h2><h3 style=\"text-align: start; line-height: 1.5;\"><strong>1.能更得心应手地处理难题</strong></h3><p style=\"text-align: start;\">长期练习冥想的人，他们更善于对自我进行探索，也更擅长用自己的感知能力接受并处理外界的信号。他们有更强的自我控制力、更持久的注意力，以及更高的效率和创作力，这些优势在他们面对生活难题时，可以帮助他们快速提出可行的方案。</p><h3 style=\"text-align: start; line-height: 1.5;\"><strong>2.人际关系得到改善</strong></h3><p style=\"text-align: start;\">人是社会性动物，不管是朋友、家人，还是恋人，在与他人相处过程中，都需要运用到我们的社交技能。长期练习冥想的人，他们的同理心和接纳能力也会更强，也更能包容他人的小缺点和不足，这对于人际交往是有益处的。</p><h3 style=\"text-align: start; line-height: 1.5;\"><strong>3.提高情绪管理能力</strong></h3><p style=\"text-align: start;\">冥想能够缓解消极的情绪来促进心理健康。当我们被负面能量淹没的时候。引导我们摒弃负面的情绪，坦然地让消极的想法随冥想飘远，防止过度思虑，以及过度思考带来的负面影响。</p><p style=\"text-align: start;\">由于长期坚持冥想能够增强同情心，减少痛苦，减少负面情绪，甚至于有助于创伤后应激障碍，缓解抑郁症状。</p><h3 style=\"text-align: start; line-height: 1.5;\"><strong>4.记忆力增强</strong></h3><p style=\"text-align: start;\">研究表明，坚持长期冥想者大脑内的海马体变大，这证明冥想能够增强记忆力。研究表明，长期坚持冥想，不仅能帮助年轻人群提高专注力，还能防止老年人特定注意系统老化。长期冥想的老人比没有冥想经验的老人家在处理信息以及抑制分心等表现得更好，冥想能够有效防止因年龄导致的认知下降。</p><h3 style=\"text-align: start; line-height: 1.5;\"><strong>5.作息规律，提高睡眠质量</strong></h3><p style=\"text-align: start;\">越来越多的人出现睡眠问题，深究原因都和不规律的作息有关。而练习冥想可以帮助我们建立规律的作息，从而改善睡眠问题。研究表明，冥想属于非药物治疗的一种能有效缓解失眠的心理学技术。</p><p style=\"text-align: start;\">其实在生活中，我们可以随时随地地进行冥想，比如说，闭上眼睛，去触摸一个娃娃；或者是在收拾房间的时候，叠个被子，感受被子的触感；或者是吃一个苹果，慢慢咀嚼，沉下心来品味苹果酸酸甜甜的味道，咬一口苹果的感觉。</p>', '研究表明，冥想训练能够提升心理幸福感、减轻压力和心理症状，专注于积极正向的信息，从而提升生活质量。\n冥想能够引导我们去感受生活的美好，接纳身边的事物并且接纳自己。', '2026-04-18 21:29:21');
INSERT INTO `health_news` VALUES (12, 2, '/api/v1.0/self-health-api/file/getFile?fileName=1776583268625chenpao.png', '晨跑受益无穷', '<p><img src=\"/api/v1.0/self-health-api/file/getFile?fileName=1776583345375chenpao2.png\" alt=\"/api/v1.0/self-health-api/file/getFile?fileName=1776583345375chenpao2.png\" data-href=\"/api/v1.0/self-health-api/file/getFile?fileName=1776583345375chenpao2.png\" style=\"width: 50%;\"/></p><p>晨跑能显著提升身体健康和心理状态，主要好处包括促进新陈代谢、改善心肺功能、缓解压力和焦虑、增强自律性等。</p><h3>1. 促进新陈代谢</h3><p>晨跑能够激活身体的代谢系统，加速热量消耗，帮助维持健康体重。空腹状态下进行晨跑，能促进脂肪分解，改善体脂率，从而有助于减肥和塑形。</p><h3>2. 改善心肺功能</h3><p>晨跑时，心脏和肺部的工作负荷增加，长期坚持可以增强心肌力量，提高肺活量，降低心血管疾病和呼吸系统疾病的风险。</p><h3>3. 缓解压力和焦虑</h3><p>晨跑时，身体会分泌内啡肽和多巴胺，这些神经递质能够有效缓解压力，提升愉悦感。许多晨跑者表示，晨跑后情绪更加放松，工作压力更容易处理。</p><h3>4. 提高专注力与工作效率</h3><p>晨跑后，脑部供氧充足，思维更加清晰。研究表明，晨间运动可提高当天工作学习效率约15%-20%。</p><h3>5. 增强自律性</h3><p>晨跑需要克服惰性，长期坚持能够培养自律性。这种积极的生活态度会延续到其他生活领域，帮助更好地规划时间，拒绝拖延。</p><h3>6. 改善睡眠质量</h3><p>规律的晨跑有助于调整生物钟，使身体在晚上更容易进入休息状态，从而改善睡眠质量。</p>', '晨跑有助于增强体质、提高免疫力并改善精神状态。运动时宜采取慢跑形式，需提前补充水分及少量食物，避免在雾天或空气质量较差的区域进行，每日建议时长约30分钟。冬季最佳时段为日出后7点或10时左右，此时地表污染物随大气对流扩散。运动地点优选公园、操场等室外氧气充足区域。', '2026-04-05 19:20:00');
INSERT INTO `health_news` VALUES (13, 5, '/api/v1.0/self-health-api/file/getFile?fileName=1776575524471youtiao.png', '单纯吃油条、蛋糕等精制碳水，不健康', '<p><img src=\"/api/v1.0/self-health-api/file/getFile?fileName=1776575619185youtiao.png\" alt=\"/api/v1.0/self-health-api/file/getFile?fileName=1776575619185youtiao.png\" data-href=\"/api/v1.0/self-health-api/file/getFile?fileName=1776575619185youtiao.png\" style=\"\"/></p><h3>血糖波动与代谢问题</h3><p>精致碳水（如白米饭、白面包、甜点）经消化后会<span style=\"color: rgb(31, 31, 31);\">快速转化为葡萄糖</span>，引起血糖骤升，促使胰岛素大量分泌以降低血糖。长期频繁的血糖波动可能导致<span style=\"color: rgb(31, 31, 31);\">胰岛素抵抗</span>，增加患<span style=\"color: rgb(67, 103, 180);\">2型糖尿病</span>的风险。此外，血糖骤降会引发饥饿感，形成“越吃越饿”的恶性循环。</p><h3><span style=\"color: rgb(67, 103, 180);\">肥胖</span>与内脏脂肪堆积</h3><p>精致碳水<span style=\"color: rgb(31, 31, 31);\">热量密度高但饱腹感差</span>，易导致摄入过量。多余葡萄糖在体内转化为脂肪，优先堆积在内脏周围，增加腹型肥胖风险。研究表明，过量精致碳水与<span style=\"color: rgb(67, 103, 180);\">脂肪肝</span>、高血脂等代谢综合征密切相关。</p><h3><span style=\"color: rgb(67, 103, 180);\">慢性病</span>风险上升</h3><ol><li><span style=\"color: rgb(31, 31, 31);\">心血管疾病</span>：长期高血糖会损伤血管内皮，增加<span style=\"color: rgb(67, 103, 180);\">动脉粥样硬化</span>风险。</li><li><span style=\"color: rgb(31, 31, 31);\">炎症反应</span>：<span style=\"color: rgb(67, 103, 180);\">血糖</span>快速波动可能激活炎症因子，促进慢性炎症，而慢性炎症与<span style=\"color: rgb(67, 103, 180);\">癌症</span>、<span style=\"color: rgb(67, 103, 180);\">关节炎</span>等疾病相关。</li><li><span style=\"color: rgb(31, 31, 31);\">认知功能下降</span>：部分研究显示，高精致碳水饮食与<span style=\"color: rgb(67, 103, 180);\">阿尔茨海默病</span>风险存在关联。</li></ol>', '长期过量摄入精致碳水可能导致血糖快速波动、肥胖、慢性病风险增加，并影响肠道健康与营养均衡。这类食物经过深度加工，纤维和营养素流失，易被快速吸收，对健康产生多方面负面影响。', '2026-04-05 19:20:52');
INSERT INTO `health_news` VALUES (14, 5, '/api/v1.0/self-health-api/file/getFile?fileName=1776575277706fruit.png', '便携水果，轻松满足需求', '<h3>懒人必备！ 6 种方便食用的水果</h3><p>一、香蕉</p><p><img src=\"/api/v1.0/self-health-api/file/getFile?fileName=1776584368358banana.png\" alt=\"/api/v1.0/self-health-api/file/getFile?fileName=1776584368358banana.png\" data-href=\"/api/v1.0/self-health-api/file/getFile?fileName=1776584368358banana.png\" style=\"width: 50%;\"/></p><p>不用削、不用切，只要拨开外皮就可以直接食用，是民众最便利的水果选择。香蕉的钾含量很高，有助于调节血压、维持水分平衡及改善肌肉与神经系统。</p><p>大根香蕉（可食量 125 公克）：热量约 103 大卡，相当于 2 份水果。</p><p>小根香蕉（可食量 70 公克）：热量约 58 大卡，相当于 1 份水果。</p><p>二、小番茄</p><p><img src=\"/api/v1.0/self-health-api/file/getFile?fileName=1776584450779xiaofanqie.png\" alt=\"/api/v1.0/self-health-api/file/getFile?fileName=1776584450779xiaofanqie.png\" data-href=\"/api/v1.0/self-health-api/file/getFile?fileName=1776584450779xiaofanqie.png\" style=\"width: 50%;\"/></p><p>小番茄有丰富的茄红素，可以减少自由基对身体的伤害，延缓细胞老化，帮助养颜美容。小番茄清洗后，去除蒂头就可以直接吃，对外食族相当友善。</p><p>三、猕猴桃</p><p><img src=\"/api/v1.0/self-health-api/file/getFile?fileName=1776584501731mihoutao.png\" alt=\"/api/v1.0/self-health-api/file/getFile?fileName=1776584501731mihoutao.png\" data-href=\"/api/v1.0/self-health-api/file/getFile?fileName=1776584501731mihoutao.png\" style=\"width: 50%;\"/></p><p>口感酸甜，外表毛茸茸的猕猴桃，有丰富的叶酸、维生素A、维生素C、维生素E以及一种蛋白质分解酵素，饭后很容易肚子胀胀的人，可以吃1 颗猕猴桃助消化。猕猴桃连皮带肉吃，营养超加分！如果没办法接受带皮吃，切一刀直接用汤匙挖来吃也可以。</p><p>四、苹果</p><p><img src=\"/api/v1.0/self-health-api/file/getFile?fileName=1776584585632apple.png\" alt=\"/api/v1.0/self-health-api/file/getFile?fileName=1776584585632apple.png\" data-href=\"/api/v1.0/self-health-api/file/getFile?fileName=1776584585632apple.png\" style=\"width: 50%;\"/></p><p>苹果味甘性温和，果皮富含 β-胡萝卜素、山茶酚和懈皮素，营养价值比果肉还要高。外皮的果蜡是天然的，有些是无毒可食用的人工果蜡，可以防止水分散失、防虫害、提高保存性，不必担心会对健康造成影响，清洗干净就可以拿来啃，早上出门放1颗在包包里面超方便。</p><p>五、橘子</p><p><img src=\"/api/v1.0/self-health-api/file/getFile?fileName=1776584613768image.png\" alt=\"/api/v1.0/self-health-api/file/getFile?fileName=1776584613768image.png\" data-href=\"/api/v1.0/self-health-api/file/getFile?fileName=1776584613768image.png\" style=\"width: 50%;\"/></p><p>促进通便、降低胆固醇； <span style=\"color: rgb(51, 51, 51);\">橘子</span>内侧薄皮含有膳食纤维及果胶，可以促进通便，并且可以降低胆固醇。</p><p><br></p><p>六、葡萄</p><p><img src=\"/api/v1.0/self-health-api/file/getFile?fileName=1776584651616image.png\" alt=\"/api/v1.0/self-health-api/file/getFile?fileName=1776584651616image.png\" data-href=\"/api/v1.0/self-health-api/file/getFile?fileName=1776584651616image.png\" style=\"width: 50%;\"/></p><p>葡萄皮薄脆甜又多汁，是很多人喜爱的水果，红葡萄热量最低，每 15 颗（可食量 100 公克）约 60 大卡。果皮中存在原花青素与白藜芦醇（Resveratrol），具有强大的抗氧化能力，可以养颜美容、预防心血管疾病、抗癌，食用前用流动的水清洗，就能让流水带走葡萄表皮上残留的农药。</p>', '水果是一种自然界的宝藏，具有丰富的营养价值和健康益处。然而，虽然常吃水果对我们的健康十分重要，但我们也需要注意不要过于单一地选择水果种类。', '2026-04-05 19:21:30');
INSERT INTO `health_news` VALUES (15, 5, '/api/v1.0/self-health-api/file/getFile?fileName=1776575121070bacaifanqie.png', '早餐加入菠菜、番茄等深色蔬菜，很健康', '<h3>番茄与菠菜的营养互补性</h3><p><img src=\"/api/v1.0/self-health-api/file/getFile?fileName=1776583579244bacaifanqie.png\" alt=\"/api/v1.0/self-health-api/file/getFile?fileName=1776583579244bacaifanqie.png\" data-href=\"/api/v1.0/self-health-api/file/getFile?fileName=1776583579244bacaifanqie.png\" style=\"width: 50%;\"/></p><p style=\"text-indent: 2em; text-align: justify;\">西红柿和菠菜一起吃具有补充营养、促进消化、保护眼睛、预防心血管疾病、增强免疫力等好处。</p><p style=\"text-indent: 2em; text-align: justify;\"><strong>1.补充营养</strong>：西红柿富含维生素C、维生素E、番茄红素等营养成分，菠菜含有丰富的维生素A、维生素K、铁、钙等。两者搭配食用，能为人体提供更全面的营养物质，满足身体多种需求。</p><p style=\"text-indent: 2em; text-align: justify;\"><strong>2.促进消化</strong>：西红柿中的有机酸能促进胃液分泌，有助于食物消化。菠菜富含膳食纤维，可促进肠道蠕动，增加粪便体积，预防便秘。二者一起吃，能在一定程度上改善消化系统功能。</p><p style=\"text-indent: 2em; text-align: justify;\"><strong>3.保护眼睛</strong>：西红柿中的维生素A和菠菜中的胡萝卜素，在人体内可转化为视黄醛或视黄醇，有助于保护视网膜，维持正常视觉功能，对预防夜盲症和干眼症有一定作用。</p><p style=\"text-indent: 2em; text-align: justify;\"><br></p><p style=\"text-indent: 2em; text-align: justify;\"><strong>4.预防心血管疾病</strong>：西红柿中的番茄红素具有抗氧化作用，能降低胆固醇，减少血管壁上的脂质沉积。菠菜中的叶酸可降低血液中同型半胱氨酸水平，对心血管健康有益。两者共同作用，可在一定程度上降低心血管疾病的发生风险。</p><p style=\"text-indent: 2em; text-align: justify;\"><strong>5.增强免疫力</strong>：西红柿和菠菜中含有的多种维生素和矿物质，能参与人体免疫系统的调节，促进免疫细胞的生成和活性，从而增强机体的抵抗力，帮助人体抵御外界病原体的入侵。</p><p style=\"text-indent: 2em; text-align: justify;\">综上所述，西红柿和菠菜一起吃对人体健康有多方面的益处。在日常饮食中，可以适当将这两种蔬菜搭配食用，以获取更丰富的营养，维持身体的健康状态。但饮食应注重多样化，不能仅依赖某几种食物。</p>', '二者搭配不仅不会产生有害物质，还能互补营养。菠菜富含铁、膳食纤维和维生素K，番茄含有丰富的维生素C和番茄红素，适量同食对健康有益。', '2026-04-05 19:22:33');
INSERT INTO `health_news` VALUES (16, 5, '/api/v1.0/self-health-api/file/getFile?fileName=1776537236030vegetable.png', '蔬菜多吃，有好处', '<p><img src=\"/api/v1.0/self-health-api/file/getFile?fileName=17765759331701776537236030vegetable.png\" alt=\"/api/v1.0/self-health-api/file/getFile?fileName=17765759331701776537236030vegetable.png\" data-href=\"/api/v1.0/self-health-api/file/getFile?fileName=17765759331701776537236030vegetable.png\" style=\"\"/></p><p><span style=\"color: rgb(0, 0, 0); background-color: rgb(245, 245, 245);\">多吃蔬菜对健康有显著益处，主要包括：</span><span style=\"color: rgb(31, 31, 31);\">补充维生素与矿物质</span><span style=\"color: rgb(0, 0, 0); background-color: rgb(245, 245, 245);\">、</span><span style=\"color: rgb(31, 31, 31);\">促进肠道健康</span><span style=\"color: rgb(0, 0, 0); background-color: rgb(245, 245, 245);\">、</span><span style=\"color: rgb(31, 31, 31);\">降低慢性病风险</span><span style=\"color: rgb(0, 0, 0); background-color: rgb(245, 245, 245);\">等。以下是具体分析：</span></p><p style=\"text-align: start;\"><span style=\"color: rgb(31, 31, 31);\">1.提供丰富营养素</span></p><p style=\"text-align: start;\">蔬菜是天然的营养库，富含维生素（如维生素C、<span style=\"color: rgb(67, 103, 180);\">叶酸</span>）、矿物质（如钾、镁、钙）及植物化学物质。例如，绿叶菜中的维生素K有助于骨骼健康，番茄中的番茄红素具有抗氧化作用。</p><p style=\"text-align: start;\"><span style=\"color: rgb(31, 31, 31);\">2.改善消化功能</span></p><p style=\"text-align: start;\">蔬菜中的<span style=\"color: rgb(31, 31, 31);\">膳食纤维</span>能促进肠道蠕动，预防<span style=\"color: rgb(67, 103, 180);\">便秘</span>。纤维还能作为益生元，滋养肠道有益菌群，维持消化系统平衡。</p><p style=\"text-align: start;\"><span style=\"color: rgb(31, 31, 31);\">3.辅助体重管理</span></p><p style=\"text-align: start;\">大部分蔬菜热量低且水分含量高，增加饱腹感的同时减少总热量摄入。例如，西兰花、黄瓜等适合作为减脂餐的组成部分。</p><p style=\"text-align: start;\"><span style=\"color: rgb(31, 31, 31);\">4.保护心血管健康</span></p><p style=\"text-align: start;\">蔬菜中的钾元素帮助调节<span style=\"color: rgb(67, 103, 180);\">血压</span>，纤维可降低胆固醇。研究表明，多吃深色蔬菜（如菠菜、紫甘蓝）与<span style=\"color: rgb(67, 103, 180);\">心脏病</span>风险下降相关。</p><p style=\"text-align: start;\"><span style=\"color: rgb(31, 31, 31);\">5.抗氧化与延缓衰老</span></p><p style=\"text-align: start;\">胡萝卜素、花青素等抗氧化物质能中和自由基，减缓细胞氧化损伤。蓝莓、红椒等色彩鲜艳的蔬菜抗氧化能力尤为突出。</p><p style=\"text-align: start;\"><span style=\"color: rgb(31, 31, 31);\">6.稳定血糖水平</span></p><p style=\"text-align: start;\">非淀粉类蔬菜（如芹菜、芦笋）升糖指数低，纤维还能延缓糖分吸收，帮助<span style=\"color: rgb(67, 103, 180);\">糖尿病</span>患者或血糖偏高者控制病情。</p><p style=\"text-align: start;\"><span style=\"color: rgb(31, 31, 31);\">7.增强免疫力</span></p><p style=\"text-align: start;\">维生素C（如青椒、西兰花）和维生素A（如胡萝卜、南瓜）支持免疫细胞功能，降低感染风险。</p><p style=\"text-align: start;\"><span style=\"color: rgb(31, 31, 31);\">8.改善皮肤状态</span></p><p style=\"text-align: start;\">蔬菜中的水分、维生素C和抗氧化成分有助于保持皮肤弹性，减少干燥和<span style=\"color: rgb(67, 103, 180);\">炎症</span>。例如，黄瓜敷脸或食用都能辅助保湿。</p><p style=\"text-align: start;\"><span style=\"color: rgb(31, 31, 31);\">9.降低癌症风险</span></p><p style=\"text-align: start;\">十字花科蔬菜（如卷心菜、羽衣甘蓝）含硫代葡萄糖苷，研究显示其代谢产物可能抑制某些癌细胞生长。</p><p style=\"text-align: start;\"><span style=\"color: rgb(31, 31, 31);\">10.维持身体酸碱平衡</span></p><p style=\"text-align: start;\">蔬菜多为碱性食物，可中和肉类、谷物代谢产生的酸性物质，预防骨质疏松和疲劳。</p><p style=\"text-align: start;\"><br></p><p style=\"text-align: start;\"><span style=\"color: rgb(31, 31, 31);\"><strong>多样化摄入是关键</strong></span><strong>，建议每天选择不同颜色、种类的蔬菜（如深绿色、红色、紫色），并注意烹饪方式（少油快炒或生吃），以最大化营养吸收。特殊人群（如</strong><span style=\"color: rgb(67, 103, 180);\"><strong>肾病</strong></span><strong>患者）需根据医生建议调整蔬菜种类和摄入量。</strong></p>', '多吃蔬菜的10个好处', '2026-04-05 19:24:06');
INSERT INTO `health_news` VALUES (17, 4, '/api/v1.0/self-health-api/file/getFile?fileName=1776588483535xinlijiankang.png', '心理健康：重中之重', '<h2 style=\"text-align: start; line-height: 1.5;\"><strong>什么是心理健康</strong></h2><p style=\"text-align: start;\">心理健康是指心理的各个方面及活动过程处于一种良好或正常的状态。心理健康的理想状态是保持性格完好、智力正常、认知正确、情感适当、意志合理、态度积极、行为恰当、适应良好的状态。</p><p style=\"text-align: start;\">心理健康受到遗传和环境的双重影响，尤其是幼年时期的原生家庭的教养方式，对心理健康的发展影响甚大。心理健康突出在社交、生产、生活上能与其他人保持较好的沟通或配合，能良好地处理生活中发生的各种情况。</p><p style=\"text-align: start;\"><img src=\"/api/v1.0/self-health-api/file/getFile?fileName=1776588527297image.png\" alt=\"/api/v1.0/self-health-api/file/getFile?fileName=1776588527297image.png\" data-href=\"/api/v1.0/self-health-api/file/getFile?fileName=1776588527297image.png\" style=\"width: 50%;\"></p><p style=\"text-align: start;\">一 具有充分的适应力；</p><p style=\"text-align: start;\">二 能充分地了解自己，并对自己的能力做出适当的评价；</p><p style=\"text-align: start;\">三 生活的目标切合实际；</p><p style=\"text-align: start;\">四 不脱离现实环境；</p><p style=\"text-align: start;\">五 能保持人格的完整与和谐；</p><p style=\"text-align: start;\">六 善于从经验中学习；</p><p style=\"text-align: start;\">七 能保持良好的人际关系；</p><p style=\"text-align: start;\">八 能适度地发泄自己的情绪和控制自己的情绪；</p><p style=\"text-align: start;\">九 在不违背集体利益的前提下，能够有限度地发挥个性；</p><p style=\"text-align: start;\">十 在不违背社会规范的前提下，能够恰当地满足个人的基本需求。</p><h2 style=\"text-align: start; line-height: 1.5;\"><strong>保持心理健康的方法</strong></h2><p><img src=\"/api/v1.0/self-health-api/file/getFile?fileName=1776588567449image.png\" alt=\"/api/v1.0/self-health-api/file/getFile?fileName=1776588567449image.png\" data-href=\"/api/v1.0/self-health-api/file/getFile?fileName=1776588567449image.png\" style=\"width: 50%;\"/></p><p style=\"text-align: start;\">1、接受自己：在生活中一定要学会接受自己，并且爱自己。若总是排斥自己，容易导致愧疚、羞耻感以及抑郁问题的产生；</p><p style=\"text-align: start;\">2、学会放手：应积极面对生活中遇到的困难，对于没有办法控制的情形，也应该选择积极、乐观应对；</p><p style=\"text-align: start;\">3、和他人联系：和朋友或家人之间保持联系有利于心理健康，在此过程中，不管是烦恼还是快乐，都可以和他人分享，从而体会生活中的酸甜苦辣；</p><p style=\"text-align: start;\">4、避免负面情绪：生活中应该尽量避免负面情绪，可以把一些比较难的事情当成一种挑战，同时也应该保持自我，学会释放压力；</p><p style=\"text-align: start;\">5、养成良好习惯：平时要做到早睡早起，注意饮食的合理搭配，并保持身体健康，与身体不健康的人群相比，身体健康者的心理大多更加快乐与积极；</p><p style=\"text-align: start;\">6、经常笑：笑声本身如一味良药，经常笑可以表达人们的快乐和乐观，也可以缓解一些压力以及负面情绪；</p><p style=\"text-align: start;\">7、寻找希望：内心可以拥有一份属于自己的信仰，在遇到黑暗时期时，信仰可以让人们保持内心的希望和阳光；</p><p style=\"text-align: start;\">8、投入生活：可结合自身情况，每天制定一份计划，让自身生活变得忙碌起来，在适当的忙碌过程中，有利于精力的集中，可避免去思考一些消极因素；</p><p style=\"text-align: start;\">9、学会适应：当自身过于呆板，不能适应周围环境时，可产生较多的焦虑感，学会适应可让心理变得更加健康；</p><p style=\"text-align: start;\">10、寻求帮助：若生活中真的遇到无法跨越的难题，可寻求专业的心理医师，帮助自己渡过难关，恢复心理健康。</p><p style=\"text-align: start;\">保持心理健康的方法多样，不止10种方法，但真正的解药是自己的内心和思想。生活本来就有好有坏，遇到难题积极面对，一般不会影响心理健康。</p>', '心理健康意味着拥有幸福感，在日常生活中得心应手，并且在面对挑战时有自信心。 与身体健康一样，也有许多活动能帮助你改善心智健康。', '2026-04-19 16:49:49');

-- ----------------------------
-- Table structure for health_record
-- ----------------------------
DROP TABLE IF EXISTS `health_record`;
CREATE TABLE `health_record`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '用户健康记录表主键ID，自增',
  `user_id` int NULL DEFAULT NULL COMMENT '用户ID，外键，关联的是用户表',
  `health_model_id` int NULL DEFAULT NULL COMMENT '健康模型ID，外键，关联的是健康模型表',
  `value` double NULL DEFAULT NULL COMMENT '记录的值',
  `create_time` datetime NULL DEFAULT NULL COMMENT '记录时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 51 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin COMMENT = '健康记录表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of health_record
-- ----------------------------
INSERT INTO `health_record` VALUES (6, 62, 4, 81.5, '2026-03-28 16:22:23');
INSERT INTO `health_record` VALUES (7, 62, 5, 9.3, '2026-03-28 16:22:23');
INSERT INTO `health_record` VALUES (8, 62, 4, 60.6, '2026-03-28 16:22:36');
INSERT INTO `health_record` VALUES (9, 62, 5, 7.9, '2026-03-28 16:22:36');
INSERT INTO `health_record` VALUES (10, 62, 4, 61.3, '2026-03-28 19:55:52');
INSERT INTO `health_record` VALUES (11, 62, 2, 120, '2026-03-28 20:24:38');
INSERT INTO `health_record` VALUES (12, 62, 2, 116, '2026-03-28 20:25:01');
INSERT INTO `health_record` VALUES (13, 62, 2, 79, '2026-03-28 20:27:48');
INSERT INTO `health_record` VALUES (14, 62, 6, 21.3, '2026-04-01 12:55:22');
INSERT INTO `health_record` VALUES (15, 62, 6, 10.23, '2026-04-01 12:55:32');
INSERT INTO `health_record` VALUES (16, 62, 6, 33.71, '2026-04-01 12:55:48');
INSERT INTO `health_record` VALUES (17, 62, 6, 21.3, '2026-04-01 15:12:19');
INSERT INTO `health_record` VALUES (18, 62, 6, 21.3, '2026-04-01 16:20:45');
INSERT INTO `health_record` VALUES (19, 62, 6, 31.15, '2026-04-01 16:20:53');
INSERT INTO `health_record` VALUES (20, 63, 6, 21.3, '2026-04-05 16:28:22');
INSERT INTO `health_record` VALUES (21, 62, 2, 110, '2026-04-05 19:59:07');
INSERT INTO `health_record` VALUES (22, 62, 6, 21, '2026-04-05 19:59:07');
INSERT INTO `health_record` VALUES (24, 62, 2, 90, '2026-04-07 11:42:39');
INSERT INTO `health_record` VALUES (25, 62, 6, 21.1, '2026-04-07 11:42:39');
INSERT INTO `health_record` VALUES (26, 62, 9, 65, '2026-04-07 11:42:39');
INSERT INTO `health_record` VALUES (27, 62, 10, 130, '2026-04-07 11:42:39');
INSERT INTO `health_record` VALUES (28, 62, 5, 8.5, '2026-04-07 11:42:39');
INSERT INTO `health_record` VALUES (29, 62, 4, 60, '2026-04-07 11:42:39');
INSERT INTO `health_record` VALUES (30, 62, 6, 20.26, '2026-04-07 11:46:33');
INSERT INTO `health_record` VALUES (31, 60, 2, 70, '2026-04-18 17:18:20');
INSERT INTO `health_record` VALUES (32, 60, 6, 22.68, '2026-04-18 17:19:56');
INSERT INTO `health_record` VALUES (33, 60, 6, 22.68, '2026-04-18 17:20:10');
INSERT INTO `health_record` VALUES (34, 60, 2, 85, '2026-04-19 17:19:34');
INSERT INTO `health_record` VALUES (35, 60, 6, 23, '2026-04-19 17:19:34');
INSERT INTO `health_record` VALUES (36, 60, 9, 70, '2026-04-19 17:19:34');
INSERT INTO `health_record` VALUES (37, 60, 10, 100, '2026-04-19 17:19:34');
INSERT INTO `health_record` VALUES (38, 60, 12, 96, '2026-04-19 17:19:34');
INSERT INTO `health_record` VALUES (39, 60, 13, 20, '2026-04-19 17:19:34');
INSERT INTO `health_record` VALUES (40, 60, 14, 2, '2026-04-19 17:19:34');
INSERT INTO `health_record` VALUES (41, 60, 2, 90, '2026-04-19 17:24:07');
INSERT INTO `health_record` VALUES (42, 60, 6, 24, '2026-04-19 17:24:44');
INSERT INTO `health_record` VALUES (43, 60, 9, 80, '2026-04-19 17:25:19');
INSERT INTO `health_record` VALUES (44, 60, 10, 100, '2026-04-19 17:25:27');
INSERT INTO `health_record` VALUES (45, 60, 11, 7.9, '2026-04-19 17:25:39');
INSERT INTO `health_record` VALUES (46, 60, 12, 94, '2026-04-19 17:25:46');
INSERT INTO `health_record` VALUES (47, 60, 13, 21, '2026-04-19 17:25:55');
INSERT INTO `health_record` VALUES (48, 60, 14, 1.5, '2026-04-19 17:26:04');
INSERT INTO `health_record` VALUES (49, 63, 6, 21.3, '2026-04-19 17:31:51');
INSERT INTO `health_record` VALUES (50, 63, 6, 22.49, '2026-04-19 17:31:58');

-- ----------------------------
-- Table structure for recipe
-- ----------------------------
DROP TABLE IF EXISTS `recipe`;
CREATE TABLE `recipe`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '食谱表主键ID，自增',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '食谱名',
  `cover` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '封面',
  `type_id` int NULL DEFAULT NULL COMMENT '食谱类别ID，外键，通过后端枚举类进行管理',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL COMMENT '内容',
  `user_id` int NULL DEFAULT NULL COMMENT '用户ID，外键，关联的是用户表',
  `is_public` tinyint(1) NULL DEFAULT NULL COMMENT '是否是公开食谱，如果是公开食谱，需要管理员审核，私人食谱就是能自己用',
  `is_audit` tinyint(1) NULL DEFAULT NULL COMMENT '是否已经审核',
  `create_time` datetime NULL DEFAULT NULL COMMENT '发布时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 19 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin COMMENT = '食谱信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of recipe
-- ----------------------------
INSERT INTO `recipe` VALUES (2, '公开食谱测试（辣子鸡）', '/api/v1.0/self-health-api/file/getFile?fileName=laziji.png', 1, '<h1 style=\"text-align: start;\">家常辣子鸡制作步骤</h1><ol><li style=\"text-align: start;\">食材准备：鸡腿肉 500 克切成 2 厘米见方的小块，用 1 勺料酒、少许盐、白胡椒粉抓匀，再加 1 勺淀粉腌制 20 分钟；干辣椒剪成段（根据嗜辣程度调整），生姜切片，大蒜切末，葱切段，准备适量花椒、白芝麻。</li><li style=\"text-align: start;\">炸制鸡肉：锅中倒油烧至六成热（筷子插入有细小气泡），放入鸡块炸至表面微黄后捞出；待油温升至八成热，复炸 1 分钟至金黄酥脆，捞出控油备用。</li><li style=\"text-align: start;\">炒香配料：锅中留少许底油，放入姜片、蒜末、葱段爆香，加入花椒和干辣椒段炒出辣味（注意小火避免炒糊），可加 1 勺豆瓣酱增加风味。</li><li style=\"text-align: start;\">翻炒入味：倒入炸好的鸡块，大火快速翻炒 2 分钟，让辣椒和花椒的香味裹满鸡肉，加少许生抽调味，最后撒上白芝麻和葱花翻炒均匀即可出锅。<br></li><li style=\"text-align: start;\">小贴士：喜欢口感更丰富可加少许花生米，鸡肉复炸能保证外酥里嫩，辣椒和花椒用量可根据接受度调整，搭配米饭风味更佳。</li></ol>', 62, 1, 1, '2026-04-02 14:52:36');
INSERT INTO `recipe` VALUES (16, '宫保鸡丁', '/api/v1.0/self-health-api/file/getFile?fileName=1776588909040gongbaojiding.png', 2, '<p>这道菜色泽红亮，味道鲜美，辣中带甜，是川菜中的经典代表。</p><h3 style=\"text-align: start;\">宫保鸡丁的做法步骤</h3><p>步骤 1</p><p>准备食材： 1.鸡胸肉洗净，切成1厘米见方的丁。 2.花生米提前用水泡发，然后沥干水分备用。 3.干辣椒剪成小段，去籽。 4.葱切成段，姜切片，蒜切末。</p><p>步骤 2</p><p>腌制鸡肉： 将切好的鸡丁放入碗中，加入1汤匙料酒、1汤匙酱油、1茶匙盐和1汤匙淀粉，搅拌均匀，腌制15分钟。</p><p>步骤 3</p><p>调制宫保汁： 另取一个小碗，加入1汤匙酱油、1汤匙料酒、1汤匙醋、1汤匙白糖和适量清水，搅拌均匀备用。</p><p>步骤 4</p><p>炒制花生米： 锅中倒入适量食用油，油温升至五成热时，放入花生米，小火炸至金黄色，捞出沥油备用。</p><p>步骤 5</p><p>炒制宫保鸡丁： 1.锅中留底油，油热后放入花椒，小火炒香，然后捞出花椒。 2.加入干辣椒段，小火炒至辣椒变色。 3.加入葱段、姜片和蒜末，炒出香味。 4.倒入腌制好的鸡丁，大火快速翻炒至鸡肉变色。 5.倒入调好的宫保汁，翻炒均匀，让鸡肉充分吸收调料。 6.加入炸好的花生米，快速翻炒均匀。 7.最后加入剩余的淀粉水，勾芡，使菜肴看起来更加光亮。 8.炒至汤汁浓稠，出锅前撒上葱花，翻炒均匀即可。</p><p>步骤 6</p><p>装盘： 将炒好的宫保鸡丁盛入盘中，可以撒上一些葱花作为装饰。</p><h3>宫保鸡丁的小贴士</h3><p>鸡肉腌制时加入淀粉可以保持肉质的嫩滑。<br>炸花生米时火候要小，以免炸焦。<br>炒制过程中火候要大，快速翻炒，以保持菜肴的鲜香和口感。<br>宫保汁的比例可以根据个人口味进行调整，喜欢酸甜口味的可以多加一些糖和醋。</p>', 60, 1, 1, '2026-04-19 16:56:36');
INSERT INTO `recipe` VALUES (17, '私教减脂餐', '/api/v1.0/self-health-api/file/getFile?fileName=1776589753526zhangsanjianzhi.png', 1, '<p><img src=\"/api/v1.0/self-health-api/file/getFile?fileName=1776589781791zhangsanjianzhi.png\" alt=\"/api/v1.0/self-health-api/file/getFile?fileName=1776589781791zhangsanjianzhi.png\" data-href=\"/api/v1.0/self-health-api/file/getFile?fileName=1776589781791zhangsanjianzhi.png\" style=\"\"/></p>', 60, 0, 0, '2026-04-19 17:09:46');
INSERT INTO `recipe` VALUES (18, '杏鲍菇炒牛肉', '/api/v1.0/self-health-api/file/getFile?fileName=1776590127532xingbaoguniurou.png', 2, '<p><span style=\"color: rgb(0, 0, 0); background-color: rgb(248, 244, 241); font-size: 24px;\">杏鲍菇炒牛肉是一道鲜嫩多汁、香气扑鼻的家常菜，关键在于牛肉腌制、杏鲍菇处理和火候掌握。</span></p><p><img src=\"/api/v1.0/self-health-api/file/getFile?fileName=1776590159247xingbaoguniurou.png\" alt=\"/api/v1.0/self-health-api/file/getFile?fileName=1776590159247xingbaoguniurou.png\" data-href=\"/api/v1.0/self-health-api/file/getFile?fileName=1776590159247xingbaoguniurou.png\" style=\"width: 50%;\"/></p><h2 style=\"text-align: start;\">食材准备</h2><ul><li style=\"text-align: start;\">主料：牛里脊或牛板腱 150-200克，杏鲍菇 1-3根（约250克）</li><li style=\"text-align: start;\">辅料：葱、姜、蒜适量，青红椒或胡萝卜可选</li><li style=\"text-align: start;\">调味料：生抽 1勺，蚝油 1勺，料酒 1勺，老抽少许，糖 1小勺，盐适量，黑胡椒粉少许，淀粉 1-2勺，食用油适量</li></ul><h2 style=\"text-align: start;\">牛肉处理</h2><ol><li style=\"text-align: start;\">牛肉逆纹切薄片或切粒，去筋膜，口感更嫩。</li><li style=\"text-align: start;\">加入生抽、料酒、蚝油、淀粉和少许黑胡椒粉抓匀，封油或喷少量油锁住水分，腌制 5-20 分钟。 </li><li style=\"text-align: start;\">冷冻 10-15 分钟再切可增加切片硬度，便于操作</li></ol><h2 style=\"text-align: start;\">杏鲍菇处理</h2><ol><li style=\"text-align: start;\">洗净后可切厚片或手撕成大拇指粗条，保持不规则边缘更易挂汁。 </li><li style=\"text-align: start;\">炒前轻轻挤干水分，避免炒制时出水过多。</li><li style=\"text-align: start;\">可先干煸至表面微黄、出水收干，口感更香弹。</li></ol><h2 style=\"text-align: start;\">炒制步骤</h2><ol><li style=\"text-align: start;\">热锅冷油，爆香葱姜蒜，快速滑炒牛肉至变色后盛出备用。 </li><li style=\"text-align: start;\">锅中少量油，中火炒杏鲍菇 1-2 分钟至微焦，加入盐、糖调味，炒匀后盛出。</li><li style=\"text-align: start;\">回锅加入牛肉和杏鲍菇，加入调好的酱汁（生抽、蚝油、老抽、料酒、糖、少量水淀粉），大火快速翻炒 30 秒至均匀裹汁。</li><li style=\"text-align: start;\">出锅前撒葱段或滴几滴芝麻油增香。</li></ol><h2 style=\"text-align: start;\">小贴士</h2><ul><li style=\"text-align: start;\">牛肉嫩滑关键：逆纹切、淀粉腌制、热锅快炒。</li><li style=\"text-align: start;\">杏鲍菇不吸油：先干煸去水分，口感更弹。</li><li style=\"text-align: start;\">火候控制：全程大火快炒，避免牛肉老、杏鲍菇出水。</li><li style=\"text-align: start;\">可根据喜好加入彩椒或洋葱增加色彩和口感。</li><li style=\"text-align: start;\">剩菜可夹馒头或微波加热，风味依旧。 这道菜制作时间约 10-15 分钟，牛肉鲜嫩、杏鲍菇香滑，酱汁浓郁，非常下饭，适合家庭快手菜或节日餐桌。</li></ul>', 60, 1, 1, '2026-04-19 17:17:45');

-- ----------------------------
-- Table structure for user
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '用户编号',
  `account` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '用户账号',
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '用户昵称',
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '用户密码',
  `avatar` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '用户头像',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '用户邮箱',
  `role` int NULL DEFAULT NULL COMMENT '用户角色',
  `gender` tinyint(1) NULL DEFAULT NULL COMMENT '性别：1-女；2-男；',
  `birthday` date NULL DEFAULT NULL COMMENT '生日',
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '手机号',
  `create_time` datetime NULL DEFAULT NULL COMMENT '用户注册时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 64 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of user
-- ----------------------------
INSERT INTO `user` VALUES (1, 'admin', '张小帅', '14e1b600b1fd579f47433b88e8d85291', '/api/v1.0/self-health-api/file/getFile?fileName=17587779353178.png', '1339718737@qq.com', 1, 2, '2002-12-04', '16766666666', '2026-04-11 12:53:05');
INSERT INTO `user` VALUES (59, 'lichunran', '李春然', '14e1b600b1fd579f47433b88e8d85291', '/api/v1.0/self-health-api/file/getFile?fileName=lichunran.png', '123342@qq.com', 2, 1, '2001-07-11', '17687665323', '2026-03-28 17:54:48');
INSERT INTO `user` VALUES (60, 'zhangsan', '张三', '14e1b600b1fd579f47433b88e8d85291', '/api/v1.0/self-health-api/file/getFile?fileName=zhangsan.png', '23124231@qq.com', 2, 1, '2000-07-11', '16576666666', '2026-03-28 18:06:43');
INSERT INTO `user` VALUES (61, 'guihua', '桂花', '14e1b600b1fd579f47433b88e8d85291', '/api/v1.0/self-health-api/file/getFile?fileName=guihua.png', '14324@qq.com', 2, 1, NULL, NULL, '2026-03-29 14:13:04');
INSERT INTO `user` VALUES (62, 'zhaomin', '赵敏', '14e1b600b1fd579f47433b88e8d85291', '/api/v1.0/self-health-api/file/getFile?fileName=zhaomin.png', NULL, 2, 1, NULL, NULL, '2026-03-29 15:39:59');
INSERT INTO `user` VALUES (63, 'zhuifeng', '追风筝的人', '14e1b600b1fd579f47433b88e8d85291', '/api/v1.0/self-health-api/file/getFile?fileName=zhuifeng.png', '432432@qq.com', 2, 2, '1996-07-17', '17687442010', '2026-03-29 15:41:04');

SET FOREIGN_KEY_CHECKS = 1;
