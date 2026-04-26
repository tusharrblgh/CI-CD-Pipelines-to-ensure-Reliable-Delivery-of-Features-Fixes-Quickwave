package com.quickwave;
import org.springframework.web.bind.annotation.*;import java.time.Instant;import java.util.*;
@RestController @RequestMapping("/api/v1") public class FeatureController{
 @GetMapping("/health") public Map<String,Object> health(){return Map.of("status","UP","service","quickwave-api","time",Instant.now().toString());}
 @GetMapping("/features") public List<Map<String,String>> features(){return List.of(Map.of("id","QW-101","name","Reliable CI/CD","status","delivered"),Map.of("id","QW-102","name","DevSecOps Gates","status","enabled"));}
 @PostMapping("/fixes") public Map<String,Object> createFix(@RequestBody Map<String,String> body){return Map.of("fixId",UUID.randomUUID().toString(),"summary",body.getOrDefault("summary","hotfix"),"pipeline","queued");}
}
