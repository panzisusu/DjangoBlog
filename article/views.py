from django.shortcuts import render, redirect
from django.http import HttpResponse
from django.contrib.auth.decorators import login_required
from article.models import Post
from datetime import datetime

# Create your views here.


def index(request):
    # posts = Post.objects.all()
    # post_list = list()

    # for count, post in enumerate(posts):
    #     post_list.append("#{}: {}<br><hr>".format(str(count), str(post)))
    #     post_list.append("<small>{}</small><br><hr>".format(post.content))
    #     post_list.append("<h6><i>{}</i></h6></br>".format(str(post.slug)))
    #     post_list.append("<h6>{}</h6>".format(str(post.pub_date)))

    # return HttpResponse(post_list)

    posts = Post.objects.all()
    now = datetime.now()

    return render(request, "index.html", {'posts': posts, 'now': now})


@login_required
def create_post(request):
    """
    張貼文章 View
    - GET：顯示空白編輯器表單
    - POST：儲存文章並跳轉首頁
    - @login_required：未登入自動跳轉 /accounts/login/
    """
    if request.method == 'POST':
        title = request.POST.get('title', '').strip()
        slug = request.POST.get('slug', '').strip()
        content = request.POST.get('content', '').strip()

        if title and content:
            Post.objects.create(
                title=title,
                slug=slug,
                content=content,
                author=request.user
            )
            return redirect('/')

    return render(request, "article/create.html")
