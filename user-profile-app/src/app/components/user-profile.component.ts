import { Component, Input } from '@angular/core';

interface User {
  id: number;
  name: string;
  email: string;
  avatar?: string; // Optional property
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-card" *ngIf="user">
      <img [src]="user.avatar || 'https://via.placeholder.com/150'" [alt]="'Avatar of ' + user.name" class="avatar">
      <h2>{{ user.name }}</h2>
      <p class="email">Email: {{ user.email }}</p>
      <p class="id">ID: {{ user.id }}</p>
    </div>
    <div *ngIf="!user" class="error">
      No user data provided.
    </div>
  `,
  styles: [`
    .profile-card {
      border: 1px solid #ddd;
      border-radius: 8px;
      padding: 16px;
      max-width: 300px;
      text-align: center;
      box-shadow: 0 2px 4px rgba(0,0,0,0.1);
      margin: 10px;
    }
    .avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      object-fit: cover;
    }
    h2 {
      margin: 10px 0 5px 0;
    }
    .email, .id {
      margin: 4px 0;
      color: #666;
    }
    .error {
      color: red;
      font-style: italic;
    }
  `]
})
export class UserProfileComponent {
  @Input() user: User | null = null;
}