from django.db import models
import cryptography

# Create your models here.
# 今回は問い合わせフォームからデータを受け取り、DBに格納する。
# 名前、メールアドレス、所属している会社または学校(個人の場合任意)、問い合わせ内容を格納する。
class Contact(models.Model):
    # まだ入れたいデータが決まっていないのでpass
    pass