float bulletY = 400;
float bossBullet = 25;
float bossBulletY = 0;
float bossBulletX = 0;
float bossBarrierX = 250;
float bossX = 250;
float randomX1 = (float)(Math.random() * 501);
float randomX2 = (float)(Math.random() * 501);
float randomX3 = (float)(Math.random() * 501);
float[] alienYArray = {0, 0, 0,};
float[] alienXArray = {randomX1,randomX2,randomX3};
boolean[] alienAlive = {true,true,true};
boolean shooting = false;
boolean bossShooting = false;
float bulletX;
int score;
int lives = 3;
int bossLives = 10;
int bossBarrierLives = 3;

void setup(){
  size(500,500);
}

void draw(){
  background(0,0,0);
  
  //player
  fill(220,0,0);
  rect(mouseX - 25, 400, 50, 50);
  
  
  //shoot
  if (shooting){
  bulletY = bulletY - 6;
  stroke(255,255,255);
  line(bulletX, bulletY, bulletX, bulletY + 50);
  }
  if(bulletY < 0){
    shooting = false;
    bulletY = 400;
  }
  
  //boss bullet
  if (score >= 30){
    for(int i = 0; i < bossBullet; i++){
              bossBulletY = bossBulletY + 0.50;
      line(bossBulletX+i*10, bossBulletY, bossBulletX+i*10, bossBulletY + 50);
    }
  }
  if(bossBulletY >= 500){
    bossBulletY = 0;
    bossBulletX = random(width);
  }
  
  if (score >= 30) {
  for (int i = 0; i < bossBullet; i++) {
    float distanceToPlayer = dist(mouseX, 425, bossBulletX + i * 10, bossBulletY);
    if (distanceToPlayer < 15) {
      lives--;
      bossBulletY = 0;
      bossBulletX = random(width);
    }
  }
}

  
  
  //alien
  for(int i = 0; i < alienXArray.length; i++){
    if(alienAlive[i]){
      alienYArray[i] += 2;
      fill(255,255,255);
          ellipse(alienXArray[i], alienYArray[i], 50,25);
  
  //reset alien
  if(alienYArray[i] > height + 25){
    lives--;
    alienYArray[i] = -25;
    alienXArray[i] = random(width);
    for (int j = 0; j < alienAlive.length; j++){
      alienAlive[j] = true;
    }
  }
    }
  }
  
  //lives
  for (int i = 0; i < lives; i++) {
  fill(255, 0, 0);
  ellipse(30 + i * 30, 475, 25, 25);
  }
  if(lives == 0){
    noLoop();
    textSize(50);
    text("game over", 140, 200);
  }
  


  //collision dedection
  if(shooting){
    for (int i = 0; i < alienAlive.length; i++){
      if (alienAlive[i]) {
        float distanceAlien= dist(bulletX,bulletY,alienXArray[i],alienYArray[i]);
        if (distanceAlien < 30){
          alienYArray[i] = -100;
          alienAlive[i] = true;
          alienYArray[i] = -25;
          alienXArray[i] = random(width);
          shooting = false;
          bulletY = 400;
          score ++;
            if (score >= 28){
              alienAlive[i] = false;
          }
        }
      }
    }
  }
  
  //score
  if (score < 30){
  noFill();
  rect(360,10,100,60);
  fill(255,255,255);
  textSize(50);
  text(score,400,50);
  }
  

  
  //boss barriers collision
  if(bossBarrierLives >= 0){
  if(score >= 30){
    if(shooting){
      float bossBarrierDist = dist(bulletX, bulletY, 250, 10);
      if(bossBarrierDist <= 125){
        bossBarrierLives --;
        shooting = false;
        bulletY = 400;
        if(bossBarrierLives == 0){
          bossBarrierX = 900;
        }
      }
    }
  }
  }
  
  //boss barrier color
  if(bossBarrierLives == 1){
    fill(#FF1803);
  }
  if(bossBarrierLives == 2){
    fill(#FF9100);
  }
  if(bossBarrierLives == 3){
    fill(#03FFF0);
  }
  
  //boss barriers
  if(score >= 30){
    ellipse(bossBarrierX, 10, 460, 250);
  }
  
  
  
  //boss lives
  if(bossLives == 0){
    bossX = 900;
    noLoop();
    fill(255,255,255);
    textSize(50);
    text("you win", 150, 190);
  }
  
  //bossfight
  if(score >= 30){
    fill(#48FF71);
  ellipse(bossX,1,450,250);
  }
  
  //collision detection boss
  if(score >= 30){
    if(shooting){
      float bossDistance = dist(bulletX, bulletY, 250, 1);
      if(bossDistance <= 125){
        bossLives --;
        shooting = false;
        bulletY = 400;
      }
    }
  }
  
    

  
  
  }

void mouseClicked(){
  if(!shooting){
  bulletX = mouseX;
  shooting = true;
  bulletY = 400;
  }
}

  
